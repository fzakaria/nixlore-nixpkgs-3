From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.{armv7l-hf,aarch64}-multiplatform.glibc fails to build
Date: Sat, 11 Jan 2020 12:10:47 +0000
Message-ID: <77504.c573311412@nixpkgs.nixlore.dev>
In-Reply-To: <77504@nixpkgs.nixlore.dev>
References: <77504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77504#issuecomment-573311412
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems as this is a new compiler-flag introduced in GCC9. Currently checking if it's possible to build those packages locally with another `-Wno-error` (if that's true, I'd file a PR against staging).
