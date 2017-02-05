From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerdp: 20160909 -> 20170201 and rename freerdpStable to freerdp_legacy
Date: Sun, 05 Feb 2017 02:16:50 +0000
Message-ID: <22432.c277492543@nixpkgs.nixlore.dev>
In-Reply-To: <22432@nixpkgs.nixlore.dev>
References: <22432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22432#issuecomment-277492543
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about just keeping `freerdpStable` around, while making `freerdp = freerdpUnstable`, with a TODO to expunge the "stable" version asap? Seems unfortunate to hold off on this just on account of `weston`. Keeping both is the path of least resistance, I think.
