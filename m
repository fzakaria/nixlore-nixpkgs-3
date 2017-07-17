From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Mon, 17 Jul 2017 08:10:31 +0000
Message-ID: <27006.c315691345@nixpkgs.nixlore.dev>
In-Reply-To: <27006@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#issuecomment-315691345
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One big drawback of how its done now is that since everything (both cli and gui part) gets built using callPackage_i686, it uses 32bit everything for python, which isn't needed at all. If somebody knows how to fix this, let me know, I'll think about it some more too.

That's why its better to build it in two separate derivations. The one, that just builds that little binary, and the other that puts it all together in one derivation.
