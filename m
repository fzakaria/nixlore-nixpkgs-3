From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetable: init at 1.0.6
Date: Wed, 26 Jun 2019 21:09:26 +0000
Message-ID: <63788.rc297867904@nixpkgs.nixlore.dev>
In-Reply-To: <63788.rc297865945@nixpkgs.nixlore.dev>
References: <63788@nixpkgs.nixlore.dev> <63788.rc297865945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63788#discussion_r297867904
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timetable/default.nix b/pkgs/applications/office/timetable/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "timetable";
> +  version = "1.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "lainsce";
> +    repo = "timetable";

well, I shouldn't have miss this one :disappointed:
