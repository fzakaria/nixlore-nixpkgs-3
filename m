From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 cannot be (cross-)built
Date: Wed, 27 May 2020 02:41:58 +0000
Message-ID: <88554.c634393332@nixpkgs.nixlore.dev>
In-Reply-To: <88554@nixpkgs.nixlore.dev>
References: <88554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88554#issuecomment-634393332
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.aarch64-multiplatform.gcc7Stdenv` is native-built gcc that targets aarch64, as `gcc7Stdenv` is a drop-in replacement for `stdenv`.
