From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs python repl isn't very terminal-friendly
Date: Thu, 11 Aug 2016 21:50:28 +0000
Message-ID: <17607.c239304176@nixpkgs.nixlore.dev>
In-Reply-To: <17607@nixpkgs.nixlore.dev>
References: <17607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17607#issuecomment-239304176
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll survive:

```
$ du -sh $(nix-build -A readline.all)
752K    /nix/store/q97il2whcmnmcyvr62n252f1ay5i4irq-readline-6.3p08
168K    /nix/store/mbsx71lzniqhhv4fi7al50aavqmqq4a9-readline-6.3p08-dev
888K    /nix/store/2aj8lx78bfnmhmbjvh34f0amqnfibbaq-readline-6.3p08-doc
```
