From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geonkick: init at 2.3.3
Date: Tue, 24 Mar 2020 21:39:17 +0000
Message-ID: <82442.rc397477620@nixpkgs.nixlore.dev>
In-Reply-To: <82442.patch.f98e5c17a983@nixpkgs.nixlore.dev>
References: <82442@nixpkgs.nixlore.dev> <82442.patch.f98e5c17a983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82442#discussion_r397477620
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3589,6 +3589,8 @@ in
>  
>    genimage = callPackage ../tools/filesystems/genimage { };
>  
> +  geonkick = callPackage ../applications/audio/geonkick {};

Can we please split these into separate commits?
