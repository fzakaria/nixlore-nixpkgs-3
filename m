From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy: 2.0.16 -> 2.0.18
Date: Sat, 15 Dec 2018 09:19:26 +0000
Message-ID: <52187.r185348493@nixpkgs.nixlore.dev>
In-Reply-To: <52187@nixpkgs.nixlore.dev>
References: <52187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52187#pullrequestreview-185348493
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check if `propagatedBuildInputs` is still up to date: https://github.com/explosion/thinc/blob/v6.12.1/setup.py#L163-L177
