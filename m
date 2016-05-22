From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda cannot be used with AgdaStdlib from Nixpkgs
Date: Sun, 22 May 2016 20:49:20 +0000
Message-ID: <15617.c220855464@nixpkgs.nixlore.dev>
In-Reply-To: <15617@nixpkgs.nixlore.dev>
References: <15617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15617#issuecomment-220855464
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. AgdaStdlib from Nixpkgs cannot be used because Agda attempts to create an interface file next to each library source file, which fails due to a read-only filesystem.

I'm confused. Why wasn't this a problem all along? When I last touched this stuff Agda also made such interface files. I think either it put them elsewhere, or we copied the source in to `$out` while that was still mutable.
