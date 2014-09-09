From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation returns a derivation without .override capability
Date: Tue, 09 Sep 2014 21:18:41 +0000
Message-ID: <4017.c55037465@nixpkgs.nixlore.dev>
In-Reply-To: <4017@nixpkgs.nixlore.dev>
References: <4017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4017#issuecomment-55037465
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. overrideDerivation works with derivations. override instead works with functions.
