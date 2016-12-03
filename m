From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sisco.lv2: init at 0.7.0
Date: Sat, 03 Dec 2016 17:31:36 +0000
Message-ID: <20868.rc90761277@nixpkgs.nixlore.dev>
In-Reply-To: <20868.patch.98f910d7cb87@nixpkgs.nixlore.dev>
References: <20868@nixpkgs.nixlore.dev> <20868.patch.98f910d7cb87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20868#discussion_r90761277
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sisco.lv2/default.nix b/pkgs/applications/audio/sisco.lv2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +let
> +  name = "sisco.lv2-${version}";
> +  version = "0.7.0";
> +
> +  robtkVersion = "80a2585253a861c81f0bfb7e4579c75f5c73af89";
> +  robtkName = "robtk-${robtkVersion}";
> +
> +  src = fetchurl {

for github archives it's better to use fetchFromGitHub
