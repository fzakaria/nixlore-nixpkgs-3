From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bleach: mark insecure
Date: Fri, 01 Jan 2027 23:56:14 +0000
Message-ID: <599526.c8294088048@nixpkgs.nixlore.dev>
In-Reply-To: <599526@nixpkgs.nixlore.dev>
References: <599526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599526#issuecomment-8294088048
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that bleach vendors html5lib in which it fixed at least one vulnerability not fixed in our html5lib package, so let's start by marking that one insecure in https://github.com/NixOS/nixpkgs/pull/610364.
