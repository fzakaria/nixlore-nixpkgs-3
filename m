From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.6.5 -> 1.6.6
Date: Wed, 20 Sep 2017 22:06:19 +0000
Message-ID: <29612.r64131042@nixpkgs.nixlore.dev>
In-Reply-To: <29612@nixpkgs.nixlore.dev>
References: <29612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29612#pullrequestreview-64131042
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This minor update contains bugfixes so we should backport it to 17.09.

I decoupled unbound and gnutls a few months ago but reintroduced it along with some other changes (dns-root-data addition). Libunbound is used in gnutls for DANE support. I think we should support that. It is a big rebuild but not that much. Staging is probably best.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
