From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ProofGeneral: 4.2 -> 4.4
Date: Wed, 05 Oct 2016 18:48:20 +0000
Message-ID: <19267.rc82043256@nixpkgs.nixlore.dev>
In-Reply-To: <19267.patch.4e60f99b838d@nixpkgs.nixlore.dev>
References: <19267@nixpkgs.nixlore.dev> <19267.patch.4e60f99b838d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19267#discussion_r82043256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12498,8 +12498,7 @@ in
> [...]
>      prologMode = callPackage ../applications/editors/emacs-modes/prolog { };
>  
> -    proofgeneral_4_2 = callPackage ../applications/editors/emacs-modes/proofgeneral/4.2.nix {
> -      texinfo = texinfo4 ;
> +    proofgeneral = callPackage ../applications/editors/emacs-modes/proofgeneral/4.4.nix {
>        texLive = texlive.combine { inherit (texlive) scheme-basic cm-super ec; };
>      };
>      proofgeneral_4_3_pre = callPackage ../applications/editors/emacs-modes/proofgeneral/4.3pre.nix {

is there a reason, why people want 4_3_pre here? Is this reason gone now with 4_4?
