From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.0.6 -> 4.0.8 (fixes CVE-2017-15120)
Date: Mon, 11 Dec 2017 13:18:30 +0000
Message-ID: <32565.c350721660@nixpkgs.nixlore.dev>
In-Reply-To: <32565@nixpkgs.nixlore.dev>
References: <32565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32565#issuecomment-350721660
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably be backported to 17.09. The stable release still carries 4.0.4.

While `pdns-resolver` 4.1.0 was already released I would defer bumping it to the next major version until some tests have been written and/or someone has verified that our existing module still works.
