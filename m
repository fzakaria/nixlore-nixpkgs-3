From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite download loop when cache.nixos.org is unreachable
Date: Fri, 15 Sep 2017 12:59:24 +0000
Message-ID: <29390.c329775699@nixpkgs.nixlore.dev>
In-Reply-To: <29390@nixpkgs.nixlore.dev>
References: <29390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29390#issuecomment-329775699
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upcoming Nix 1.12 retries a finite number of times (5 IIRC).
