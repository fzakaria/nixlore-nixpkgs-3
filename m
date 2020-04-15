From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: gpgme build broken
Date: Wed, 15 Apr 2020 00:21:09 +0000
Message-ID: <70996.c613745757@nixpkgs.nixlore.dev>
In-Reply-To: <70996@nixpkgs.nixlore.dev>
References: <70996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70996#issuecomment-613745757
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the test invocation includes `LD_LIBRARY_PATH="../../../src/.libs:"`, thus it works on Linux.
