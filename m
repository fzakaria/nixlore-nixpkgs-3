From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.coc-*: add npm dependencies
Date: Sun, 15 Mar 2020 11:48:09 +0000
Message-ID: <82578.c599199797@nixpkgs.nixlore.dev>
In-Reply-To: <82578@nixpkgs.nixlore.dev>
References: <82578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82578#issuecomment-599199797
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if any of the added extensions in this PR require this but can I suggest adding the $HOME fix to this commit as well:
https://github.com/NixOS/nixpkgs/pull/72506/files#diff-a394ac424cb08e8ae710c7275ae578ff

Considering that this commit also adds `coc-prettier`, #72506 would then not be needed anymore.

UPDATE: Oh, it's just been merged.
