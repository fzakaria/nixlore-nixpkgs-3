From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: remove only .git folder
Date: Tue, 17 May 2016 19:56:11 +0000
Message-ID: <15469.c219834434@nixpkgs.nixlore.dev>
In-Reply-To: <15469@nixpkgs.nixlore.dev>
References: <15469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15469#issuecomment-219834434
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the nix file I posted doesn't locate packages that aren't included in the channel. I suppose temporarily sprinkling `recurseIntoAttrs` a bit in all-packages.nix would help. I think in addition to the ones in ccd1029f58a3bb9eca32d81bf3f33cb4be25cc66, melpa/emacs packages are not included.
