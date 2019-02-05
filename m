From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Tue, 05 Feb 2019 17:13:41 +0000
Message-ID: <55276.c460722492@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-460722492
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, `nscd` *is* how we provide NSS modules globally, in a standard, ABI-neutral way.
