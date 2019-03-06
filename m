From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 06 Mar 2019 21:09:27 +0000
Message-ID: <56985.c470277577@nixpkgs.nixlore.dev>
In-Reply-To: <56985@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#issuecomment-470277577
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very cool! One request from my side would be to ensure the doc comments are formatted in the loose convention understood by [nixdoc](
https://github.com/tazjin/nixdoc). This means using multi-line comments for "public" functions (those which should be included in the docs), having a `Type:` line and putting examples at the end following an `Example:` line. See #49383 for examples.

We don't include `sources.nix` in the manual generation yet, but we should and this would help 🙂
