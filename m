From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: 1.1 -> 1.2.1
Date: Mon, 03 Jul 2017 18:36:00 +0000
Message-ID: <26891.c312710896@nixpkgs.nixlore.dev>
In-Reply-To: <26891@nixpkgs.nixlore.dev>
References: <26891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26891#issuecomment-312710896
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this is a bug in `libunwind` which is trivial to patch. Its `include/libunwind-common.h` contains
```
#define UNW_VERSION_MAJOR	1
#define UNW_VERSION_MINOR	2.1
#define UNW_VERSION_EXTRA	
```
I'll look into it.
