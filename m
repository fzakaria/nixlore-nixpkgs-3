From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle optional dependencies not available on the given (host) platform?
Date: Wed, 28 Feb 2018 17:32:27 +0000
Message-ID: <35906.c369317422@nixpkgs.nixlore.dev>
In-Reply-To: <35906@nixpkgs.nixlore.dev>
References: <35906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369317422
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peeking at meta of invalid derivations works already.  EDIT: almost all attributes should work lazily, not just `meta`.
