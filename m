From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Fri, 16 Oct 2026 10:53:19 +0000
Message-ID: <566470.rc4293856442@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4292637479@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4292637479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4293856442
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016105319.sM9SDMjtRdGenrW1X_sQcrA2unYOedqabPxb8VCc4pI@z>

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -3,6 +3,7 @@
>    callPackage,
>    symlinkJoin,
>    makeBinaryWrapper,
> +  nixosTests,
>    enableAzureDevOps ? false,

This should be separate PR - thank you for your effort!
