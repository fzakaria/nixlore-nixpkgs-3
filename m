From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Deprecate string configureFlags
Date: Sun, 02 Sep 2018 22:04:21 +0000
Message-ID: <45886.c417963036@nixpkgs.nixlore.dev>
In-Reply-To: <45886@nixpkgs.nixlore.dev>
References: <45886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45886#issuecomment-417963036
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra if we wait until when we actually make the transition, then there's no time to deprecate. The whole point of depreciations is to clear the way for breaking changes that happen later; they must happen in advance to provide any benefit.
