From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit sha256 not matching nix-prefetch-git sha256 due to missing .gitignore
Date: Sun, 22 May 2016 17:48:23 +0000
Message-ID: <15627.c220845837@nixpkgs.nixlore.dev>
In-Reply-To: <15627@nixpkgs.nixlore.dev>
References: <15627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15627#issuecomment-220845837
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Best use both from the same revision to avoid the problem. I haven't tested it, as I know `fetchgit` calls `nix-prefetch-git` to do the job.
