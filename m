From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.22 -> 4.0.23
Date: Wed, 26 Dec 2018 13:51:14 +0000
Message-ID: <52826.c449969414@nixpkgs.nixlore.dev>
In-Reply-To: <52826@nixpkgs.nixlore.dev>
References: <52826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52826#issuecomment-449969414
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog
```
v4_0_23
	- Address lots of compiler warnings (assignments between different types)
	- Network speedup fixes for floppyd (TCP_CORK)
	- Typo fixes
	- Explicitly pass available target buffer size for character
	set conversions
```
