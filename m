From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: libssh2-1.9.0: 1 advisory
Date: Sun, 02 Feb 2020 10:37:47 +0000
Message-ID: <73662.c581122203@nixpkgs.nixlore.dev>
In-Reply-To: <73662@nixpkgs.nixlore.dev>
References: <73662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73662#issuecomment-581122203
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No upstream release so far.  Applying [this commit](https://github.com/libssh2/libssh2/commit/b9aa7c2) will probably be OK, but I don't feel confident enough to do that "backport".
