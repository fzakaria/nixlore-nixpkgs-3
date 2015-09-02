From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postfix upgrade fails on 15.09
Date: Wed, 02 Sep 2015 08:49:36 +0000
Message-ID: <9521.c136980635@nixpkgs.nixlore.dev>
In-Reply-To: <9521@nixpkgs.nixlore.dev>
References: <9521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9521#issuecomment-136980635
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ls -la /var/lib/postfix/master.lock
-rw------- 1 14 13 33 Jul 28 20:10 /var/lib/postfix/master.lock
```

so it's probably a stale pid lock, closing.
