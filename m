From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update EFL and Enlightenment
Date: Sat, 31 Jan 2015 20:41:44 +0000
Message-ID: <6003.c72335627@nixpkgs.nixlore.dev>
In-Reply-To: <6003@nixpkgs.nixlore.dev>
References: <6003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6003#issuecomment-72335627
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Efl_Config.h` is in ${e19.efl}/include/ and is quite a normal fix:

```
export NIX_CFLAGS_COMPILE="-I${e19.efl}/include/ethumb-1 -I${e19.efl}/include/efl-1 $NIX_CFLAGS_COMPILE"
```
