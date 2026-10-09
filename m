From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Fri, 09 Oct 2026 13:51:58 +0000
Message-ID: <571493.rc4230847412@nixpkgs.nixlore.dev>
In-Reply-To: <571493.rc4227558499@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.rc4227558499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4230847412
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009135158.NsWyjeKi67un2NzMHGgHXiUCTej2V9fNjpZyL1bE6aY@z>

> diff --git a/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch b/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch

That's understandable.
Maintainability outweighs rebuild numbers. Let's rebuild as needed.

(I had thought that `stdenv.mkDerivaiton` would't pass down `installCheckPhase` to derivation as it does for `installCheckInputs`.)
