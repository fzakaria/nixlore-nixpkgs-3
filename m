From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Updates qgis and dependencies
Date: Tue, 11 Nov 2014 07:55:21 +0000
Message-ID: <4898.c62513410@nixpkgs.nixlore.dev>
In-Reply-To: <4898@nixpkgs.nixlore.dev>
References: <4898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4898#issuecomment-62513410
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removing  `preBuild` results in a compile-error.
- Moving `libpng` at the  [beginning](https://github.com/michelk/nixpkgs/commit/141eaee873f52fd0ab00b08849ef0ec0aade18e2) of `buildInputs` doesn't solve the `libpng`-issue

I will try to figure out where `libpng-1.2.5.0`  comes from.
