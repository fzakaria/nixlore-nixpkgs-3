From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers for jsonrpclib-helix
Date: Sat, 23 Mar 2019 13:53:16 +0000
Message-ID: <54249.c475871548@nixpkgs.nixlore.dev>
In-Reply-To: <54249@nixpkgs.nixlore.dev>
References: <54249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54249#issuecomment-475871548
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I was looking at the wrong repo for electrum-dash, [this](https://github.com/akhavr/electrum-dash/) seems to be the correct one and it's being maintained apparently.

Regardless, the package in nixpkgs is hopelessly out of date and I think that unless someone feels responsible for updating it, it should be marked as unsafe ([this](http://cve.circl.lu/cve/CVE-2018-1000022) is the CVE).

If we agree on this i can proceed to do the marking.

electrum-ltc is not vulnerable for that CVE, but still it's largely unmaintained (by me) - how should we proceed there?
