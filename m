From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.18
Date: Mon, 02 Dec 2013 15:06:32 +0000
Message-ID: <1317.c29624425@nixpkgs.nixlore.dev>
In-Reply-To: <1317@nixpkgs.nixlore.dev>
References: <1317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1317#issuecomment-29624425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea about the importance of this update? (I suppose we fixed CVEs already by individual patches against previous version.)

Why I ask: I see many thousand breakages on Hydra, whereas stdenv only has a few hundred now. From that point of view it seems better to first stabilize stdenv (and merge) before making it even more complicated by this. There are even 8 months old changes in master..stdenv-updates, and many are very useful (recurring reports by users, etc.).
