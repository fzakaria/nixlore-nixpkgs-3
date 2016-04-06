From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building octave-4.0.1 results in segfault in one of the tests
Date: Wed, 06 Apr 2016 12:03:12 +0000
Message-ID: <14490.c206340330@nixpkgs.nixlore.dev>
In-Reply-To: <14490@nixpkgs.nixlore.dev>
References: <14490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14490#issuecomment-206340330
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to fix the package and would also mean we could get rid of openblas 2.14 for numpy on stable so yes, I think we should. We just need to test it again first.
