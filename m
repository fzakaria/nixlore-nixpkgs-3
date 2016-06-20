From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_stumpwm:_Added_newer_version_of_stumpwm_from_it?= =?utf-8?q?s_git_repository_(alon=E2=80=A6?=
Date: Mon, 20 Jun 2016 14:39:09 +0000
Message-ID: <16310.c227161609@nixpkgs.nixlore.dev>
In-Reply-To: <16310@nixpkgs.nixlore.dev>
References: <16310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16310#issuecomment-227161609
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't touched the  `refs/tags/0.9.9` per se, that was already in the master branch. But from the diff I can see that I have inadvertently changed the sha256 for the version 0.9.9 (but it still works on my setup, which is incredibly annoying).

@the-kenny TL;DR No, the `refs/tags/0.9.9` works perfectly, I just messed up the sha256.
