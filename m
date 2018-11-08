From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.5 -> 1.6.0
Date: Thu, 08 Nov 2018 21:33:14 +0000
Message-ID: <49928.c437163755@nixpkgs.nixlore.dev>
In-Reply-To: <49928@nixpkgs.nixlore.dev>
References: <49928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49928#issuecomment-437163755
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ /nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0/bin/syncplay-server
Traceback (most recent call last):
  File "/nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0/bin/.syncplay-server-wrapped", line 13, in <module>
    raise Exception("You must run Syncplay with Python 3.4 or newer!")
Exception: You must run Syncplay with Python 3.4 or newer!
```
should be upgraded to python3
