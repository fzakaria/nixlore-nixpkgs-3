From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS closure size increase
Date: Sun, 26 Jul 2015 11:41:24 +0000
Message-ID: <8990.c124974628@nixpkgs.nixlore.dev>
In-Reply-To: <8990@nixpkgs.nixlore.dev>
References: <8990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8990#issuecomment-124974628
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also of interest: the closure contains 3 copies of poppler:

```
6.2M    /nix/store/grx717yjk1i06db171cp9gfqvs26vsyx-poppler-glib-0.32.0/
6.9M    /nix/store/5sgyjzp9cmpkplzigw8rkdcqywwl82z1-poppler-qt4-0.32.0/
6.8M    /nix/store/1k2zyrww5c0zh71ddabq4ba78zncf97n-poppler-utils-0.32.0/
```
