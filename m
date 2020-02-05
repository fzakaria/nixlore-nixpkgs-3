From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zopfli: split outputs
Date: Wed, 05 Feb 2020 09:39:29 +0000
Message-ID: <79251.c582321789@nixpkgs.nixlore.dev>
In-Reply-To: <79251@nixpkgs.nixlore.dev>
References: <79251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79251#issuecomment-582321789
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might not be up-to-speed with how outputs are working, but I thought they should be referred to in the `installPhase`. Currently the `lib` of zopfli isn't installed at all.

https://github.com/NixOS/nixpkgs/pull/79251/files#diff-bd5c76634c2d7bd165f14613734e6bfaR21
