From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: put patches in all derivations
Date: Wed, 17 Apr 2019 20:33:10 +0000
Message-ID: <59755.c484250265@nixpkgs.nixlore.dev>
In-Reply-To: <59755@nixpkgs.nixlore.dev>
References: <59755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59755#issuecomment-484250265
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the more we bake in variables in `mkDerivation`, the more we should break up `mkDerivation` into layers like http://sandervanderburg.blogspot.com/2018/07/layered-build-function-abstractions-for.html .
