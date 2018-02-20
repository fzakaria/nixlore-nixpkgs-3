From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intellij-ultimate : init at 2017.3.4
Date: Tue, 20 Feb 2018 22:08:50 +0000
Message-ID: <35246.rc169476423@nixpkgs.nixlore.dev>
In-Reply-To: <35246.patch.34268a4ace95@nixpkgs.nixlore.dev>
References: <35246@nixpkgs.nixlore.dev> <35246.patch.34268a4ace95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35246#discussion_r169476423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15932,6 +15932,8 @@ with pkgs;
>  
>    inspectrum = libsForQt5.callPackage ../applications/misc/inspectrum { };
>  
> +  intellij-ultimate = callPackage ../applications/editors/intellij-ultimate { };

We have the whole jetbrains suite in nixpkgs already.
Try: `nix-shell -p jetbrains.idea-ultimate`
