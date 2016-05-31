From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torbrowser: 5.5.5 -> 6.0
Date: Tue, 31 May 2016 20:30:32 +0000
Message-ID: <15854.c222810554@nixpkgs.nixlore.dev>
In-Reply-To: <15854@nixpkgs.nixlore.dev>
References: <15854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15854#issuecomment-222810554
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a checkout of nixpkgs master with this patch I executed the following commands to test:

```
$ nix-build -A torbrowser
$ ./result/bin/tor-browser
```
