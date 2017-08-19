From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-1.5.14 hangs during build (lt-emoji-parser never finishes)
Date: Sat, 19 Aug 2017 15:44:57 +0000
Message-ID: <28404.c323530780@nixpkgs.nixlore.dev>
In-Reply-To: <28404@nixpkgs.nixlore.dev>
References: <28404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28404#issuecomment-323530780
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember having the same problem, I think that the following commit fixed it: https://github.com/NixOS/nixpkgs/commit/38625a8b1e67c2b4dc10b1c3f2ac5be5732e3c51

But I don't know if that could be backported?
