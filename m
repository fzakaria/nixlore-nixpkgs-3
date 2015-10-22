From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: fix build on OSX
Date: Thu, 22 Oct 2015 18:07:58 +0000
Message-ID: <10499.c150308714@nixpkgs.nixlore.dev>
In-Reply-To: <10499@nixpkgs.nixlore.dev>
References: <10499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10499#issuecomment-150308714
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak ? that's a pijul build issue, not lmdb. It looks like it has the same issue as lmdb where it tries to use gcc instead of clang
