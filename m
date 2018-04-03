From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.opencflite: fix build
Date: Tue, 03 Apr 2018 07:24:13 +0000
Message-ID: <38329.c378153892@nixpkgs.nixlore.dev>
In-Reply-To: <38329@nixpkgs.nixlore.dev>
References: <38329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38329#issuecomment-378153892
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
include/CoreFoundation/CFBase.h:58:2: error: #error Both __BIG_ENDIAN__ and __LITTLE_ENDIAN__ cannot be false
```
Maybe defining the endiannes via nix_cflags suffices?
