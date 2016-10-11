From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit interfaces: fix dependency tracking
Date: Tue, 11 Oct 2016 21:39:21 +0000
Message-ID: <19464.c253054857@nixpkgs.nixlore.dev>
In-Reply-To: <19464@nixpkgs.nixlore.dev>
References: <19464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19464#issuecomment-253054857
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait a sec, what happens if sit.dev is null in this case?

```
nix-repl> builtins.hasAttr null { foo = 1; }
error: value is null while a string was expected, at (string):1:1
```
