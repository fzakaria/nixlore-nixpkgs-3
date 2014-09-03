From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stop binutils from trying to build on Darwin
Date: Wed, 03 Sep 2014 07:03:09 +0000
Message-ID: <3465.c54259327@nixpkgs.nixlore.dev>
In-Reply-To: <3465@nixpkgs.nixlore.dev>
References: <3465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3465#issuecomment-54259327
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think binutils on modern OS X is ever a real option, because it doesn't support some of the recent changes Apple has made to its build tools.
