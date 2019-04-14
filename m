From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.annexremote: init at 1.3.1
Date: Sun, 14 Apr 2019 12:28:24 +0000
Message-ID: <59463.rc275154691@nixpkgs.nixlore.dev>
In-Reply-To: <59463.rc275154353@nixpkgs.nixlore.dev>
References: <59463@nixpkgs.nixlore.dev> <59463.rc275154353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59463#discussion_r275154691
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/annexremote/default.nix b/pkgs/development/python-modules/annexremote/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, nose
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "annexremote";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {

See 48a5d481baccb2d49305ed863b45c57f92ac6cd0
