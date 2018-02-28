From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle optional dependencies not available on the given (host) platform?
Date: Wed, 28 Feb 2018 18:11:06 +0000
Message-ID: <35906.c369330197@nixpkgs.nixlore.dev>
In-Reply-To: <35906@nixpkgs.nixlore.dev>
References: <35906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369330197
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I'm open to that. I mean I think of deps not in terms of the names but the two axes (see *unstable* nixpkgs manual), so the flattening that top-level attrs do is unfortunate. The limitations of bash mean that effectively we'll convert away from this stuff in the end so it must be just an easy superficial change.
