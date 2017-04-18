From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation: native derivations and `stdenv.cross`
Date: Tue, 18 Apr 2017 00:16:46 +0000
Message-ID: <14965.c294633042@nixpkgs.nixlore.dev>
In-Reply-To: <14965@nixpkgs.nixlore.dev>
References: <14965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14965#issuecomment-294633042
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/24610 *almost* fixes all the rest of this. We just now need to deprecate `stdenv.is*` and remove `stdenv.cross`.
