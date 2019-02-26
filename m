From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cachix is broken
Date: Tue, 26 Feb 2019 06:11:24 +0000
Message-ID: <52985.c467309179@nixpkgs.nixlore.dev>
In-Reply-To: <52985@nixpkgs.nixlore.dev>
References: <52985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52985#issuecomment-467309179
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I will do my best to support cachix in nixpkgs, but due to Haskell updates work in nixpkgs it's hard to guarantee anything.

I've patched the bug that's affecting the cachix in 673f50f4d95acac75d004e2befccd812b0bd611c and I'll make a release in next couple of days.
