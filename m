From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: skip hsparql checks
Date: Sat, 31 Oct 2015 12:17:11 +0000
Message-ID: <10729.c152730481@nixpkgs.nixlore.dev>
In-Reply-To: <10729@nixpkgs.nixlore.dev>
References: <10729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10729#issuecomment-152730481
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues with hsparql and rdf4h seem to have been fixed:
- [Test PR](https://github.com/robstewart57/hsparql/pull/16)
- [Build fail](https://github.com/robstewart57/hsparql/issues/17)

> Now on hackage: rdf4h-1.3.4 and hsparql-0.2.7 .

Nixpkgs should catch them soon I suppose.

Current hackage version of both packages work fine for me.
