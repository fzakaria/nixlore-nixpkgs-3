From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Thu, 22 Nov 2018 13:17:06 +0000
Message-ID: <45950.c441028019@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-441028019
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I squashed all the gobject-introspection commits and rebased on top of the macos patch (having them as different commits got pretty confusing). I think its correct, building atk works at least, but if you want to take a look before I push the combined commit is here: https://github.com/NixOS/nixpkgs/commit/8cf57ed1858ee1b57717678c3d0e94fb16c5b8bc
