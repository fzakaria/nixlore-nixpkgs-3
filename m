From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] thunderbird, thunderbird-bin: 68.1.1 -> 68.2.2 [Critical security fixes]
Date: Fri, 08 Nov 2019 11:01:36 +0000
Message-ID: <72006.c551584674@nixpkgs.nixlore.dev>
In-Reply-To: <72006@nixpkgs.nixlore.dev>
References: <72006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72006#issuecomment-551584674
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compilation fails on master. Probably due to some rustc version changes. On my 19.09 backport branch it works fine.

@taku0 Any idea if they already have a patch for newer rustc?
