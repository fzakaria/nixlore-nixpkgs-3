From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcodeIntel: 20191113 -> 20191115
Date: Wed, 20 Nov 2019 14:14:42 +0000
Message-ID: <73497.c556020908@nixpkgs.nixlore.dev>
In-Reply-To: <73497@nixpkgs.nixlore.dev>
References: <73497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73497#issuecomment-556020908
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on 19.09 and works for me on an 8700k.

```
[    0.000000] microcode: microcode updated early to revision 0xca, date = 2019-10-03
```

The date seems off, but that's probably due to Intels release process. It clearly updated the microcode though.
