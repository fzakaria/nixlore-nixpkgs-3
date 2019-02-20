From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't use `encoding-io` in `ghcWithPackages`
Date: Wed, 20 Feb 2019 12:43:38 +0000
Message-ID: <55854.c465558716@nixpkgs.nixlore.dev>
In-Reply-To: <55854@nixpkgs.nixlore.dev>
References: <55854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55854#issuecomment-465558716
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream package does not support building with ghc-8.6.x. Therefore, I don't think one can reasonably expect it to build with ghc-8.6.x in Nixpkgs. That's not Nixpkgs responsibility. This issue should be fixed by upstream.
