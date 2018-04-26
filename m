From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: don't use lchmod() on Linux, fix w/musl
Date: Thu, 26 Apr 2018 13:46:42 +0000
Message-ID: <39517.c384646679@nixpkgs.nixlore.dev>
In-Reply-To: <39517@nixpkgs.nixlore.dev>
References: <39517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39517#issuecomment-384646679
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really shouldn't break anything (the configure check was already "no" with glibc, it just used special checks to find that out) so I'm optimistically going ahead and merging.

Post-merge review / thoughts always appreciated, though :).
