From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: Automate git commits when updating.
Date: Tue, 31 Mar 2020 00:08:33 +0000
Message-ID: <83788.rc400567282@nixpkgs.nixlore.dev>
In-Reply-To: <83788.rc400436920@nixpkgs.nixlore.dev>
References: <83788@nixpkgs.nixlore.dev> <83788.rc400436920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83788#discussion_r400567282
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -413,6 +416,11 @@ def generate_nix(plugins: List[Tuple[str, str, Plugin]], outfile: str):
>      print(f"updated {outfile}")
>  
>  
> +def commit_changes(repo: git.Repo, *files: Path):

I knew you would and changed it in a subsequent commit.
