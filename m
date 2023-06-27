From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc should just be another library
Date: Tue, 27 Jun 2023 16:16:04 +0000
Message-ID: <26004.c1609838951@nixpkgs.nixlore.dev>
In-Reply-To: <26004@nixpkgs.nixlore.dev>
References: <26004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26004#issuecomment-1609838951
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Finally, all of this is especially relevant when it comes to common libraries like libc, libcxx, compiler-rt, tsan, libunwind. All these libraries are bundled in Zig in source form and gain native improvements when being built for your native target.

That does not sound like it'd improve the situation at all.
