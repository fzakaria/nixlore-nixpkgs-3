From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Fri, 13 Mar 2020 20:23:21 +0000
Message-ID: <82291.rc392450192@nixpkgs.nixlore.dev>
In-Reply-To: <82291.rc392447544@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev> <82291.rc392447544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#discussion_r392450192
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams/default.nix b/pkgs/applications/audio/ams/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "ams";
> +  version = "unstable-2019-04-27";
> +
> +  src = fetchgit {
> +    url = https://git.code.sf.net/p/alsamodular/ams.git;

I misread this. I thought @jonringer was arguing for removing the quotes. Pardon my confusiong.
