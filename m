From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.17.0 -> 2.17.1
Date: Tue, 29 May 2018 22:27:11 +0000
Message-ID: <41223.c392967958@nixpkgs.nixlore.dev>
In-Reply-To: <41223@nixpkgs.nixlore.dev>
References: <41223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41223#issuecomment-392967958
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed tests on Darwin don't look nice

```
t0050-filesystem.sh ................................
not ok 9 - rename (silent unicode normalization)
not ok 10 - merge (silent unicode normalization)
Dubious, test returned 1 (wstat 256, 0x100)
Failed 2/10 subtests
```
