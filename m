From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] compton: 0.1_beta2.5 -> 6.2
Date: Sun, 19 May 2019 19:04:13 +0000
Message-ID: <61681.rc285393234@nixpkgs.nixlore.dev>
In-Reply-To: <61681.rc285359370@nixpkgs.nixlore.dev>
References: <61681@nixpkgs.nixlore.dev> <61681.rc285359370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61681#discussion_r285393234
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/compton.nix b/nixos/modules/services/x11/compton.nix
> @@ -189,15 +194,11 @@ in {
>      };
>  
>      vSync = mkOption {
> -      type = types.enum [

Alright, did that as a separate commit so that we can revert it easily in the future when it's reasonable to assume everyone has upgraded.
