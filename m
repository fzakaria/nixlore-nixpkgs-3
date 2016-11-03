From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Thu, 03 Nov 2016 01:46:26 +0000
Message-ID: <15043.c258048671@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#issuecomment-258048671
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok fixed (i.e. preserved the weirdness of) cross compiling--this PR should not change the semantics of that.
