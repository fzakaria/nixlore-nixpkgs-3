From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geonkick: init at 2.3.3
Date: Wed, 25 Mar 2020 05:28:38 +0000
Message-ID: <82442.rc397616749@nixpkgs.nixlore.dev>
In-Reply-To: <82442.rc397477620@nixpkgs.nixlore.dev>
References: <82442@nixpkgs.nixlore.dev> <82442.rc397477620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82442#discussion_r397616749
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3589,6 +3589,8 @@ in
>  
>    genimage = callPackage ../tools/filesystems/genimage { };
>  
> +  geonkick = callPackage ../applications/audio/geonkick {};

Geonkick is the only program in existence that uses redkite.
Does that change your opinion?
If not, I'll happily split them up.
