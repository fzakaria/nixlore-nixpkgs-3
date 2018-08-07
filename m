From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rclone-browser: init at 1.2
Date: Tue, 07 Aug 2018 06:08:24 +0000
Message-ID: <44589.rc208107913@nixpkgs.nixlore.dev>
In-Reply-To: <44589.patch.8ad8524e2e9e@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev> <44589.patch.8ad8524e2e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589#discussion_r208107913
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
> @@ -0,0 +1,20 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "rclone-browser-${version}";
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mmozeiko";
> +    repo = "RcloneBrowser";
> +    rev = "${version}";

`rev = version`
