From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoconf 2.69 doesn't cross compile
Date: Wed, 21 Nov 2018 09:22:51 +0000
Message-ID: <50872.c440593550@nixpkgs.nixlore.dev>
In-Reply-To: <50872@nixpkgs.nixlore.dev>
References: <50872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50872#issuecomment-440593550
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fascinating.

2.13 has:
```
 nativebuildInputs = [ lzma ];
 buildInputs = [ m4 perl ];
```

2.64 has just:
```
 buildInputs = [ m4 perl ];
```
