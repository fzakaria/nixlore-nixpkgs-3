From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ectool: init at 4.9
Date: Sat, 31 Aug 2019 03:17:24 +0000
Message-ID: <66494.c526794996@nixpkgs.nixlore.dev>
In-Reply-To: <66494@nixpkgs.nixlore.dev>
References: <66494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66494#issuecomment-526794996
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Somehow I did not notice arch64 failure... :disappointed:  @petabyteboy want to take a look?

I think the error,
```
ec.c:22:10: fatal error: sys/io.h: No such file or directory
 #include <sys/io.h>
```
typically means something needs porting. Didn't look at the source though.
