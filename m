From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Add
Date: Sun, 19 Jan 2014 17:43:36 +0000
Message-ID: <1538.c32714240@nixpkgs.nixlore.dev>
In-Reply-To: <1538@nixpkgs.nixlore.dev>
References: <1538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1538#issuecomment-32714240
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've merged this as-is. Some notes:

1) I added a simple commit after to fix whitespace
2) I still think it's a good idea to hard-code gcc, but we can do that later
3) It seems rust builds llvm during the build. Is it possible to use a system llvm, or does it use some special patches or something?
