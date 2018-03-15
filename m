From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM-based cross compilation
Date: Thu, 15 Mar 2018 15:38:28 +0000
Message-ID: <36867.c373420390@nixpkgs.nixlore.dev>
In-Reply-To: <36867@nixpkgs.nixlore.dev>
References: <36867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36867#issuecomment-373420390
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens I'd argue that using clang, libc++, etc. would count as a distinct cross target - one potentially easier/simpler/cleaner to bootstrap.
