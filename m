From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nixos-option: fix evaluator to render a full submodule entry
Date: Thu, 12 Dec 2019 00:28:17 +0000
Message-ID: <75439.c564794678@nixpkgs.nixlore.dev>
In-Reply-To: <75439@nixpkgs.nixlore.dev>
References: <75439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75439#issuecomment-564794678
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch doesn't fix this problem for me.  I still get the same  "Attribute not found" error message when I run `nixos-option users.users.root` with and without this change.

I agree that this should be fixed.  I propose a slightly different way to fix it: https://github.com/chkno/nixpkgs/commit/35ac88deb15c17a9495f7607dd22bc5d4b122a84

(I'm not sure how the PR mechanics work from here.  Do I start a separate pull request?  Do you switch the source branch of this pull request from Ma27:submodule-fixes-for-nixos-option to chkno:submodule-fix-for-nixos-option?  Do you copy that commit to this PR branch?)
