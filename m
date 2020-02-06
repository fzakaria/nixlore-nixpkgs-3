From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: 0.27.8 -> 0.28.4
Date: Thu, 06 Feb 2020 01:02:35 +0000
Message-ID: <72544.c582686592@nixpkgs.nixlore.dev>
In-Reply-To: <72544@nixpkgs.nixlore.dev>
References: <72544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72544#issuecomment-582686592
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built:
- [x] `libgit2`
- [x] `libgit2-glib`
- [x] `python3.pkgs.pygit2`
- [x] `gitfs`
- [x] `gitg` (also ran successfully)

I also ran `gitfs` but did not have patience to set up FUSE to make it work. @robbinch could you please verify it still works?
