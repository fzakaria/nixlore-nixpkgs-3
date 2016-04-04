From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs25pre test suite failures
Date: Mon, 04 Apr 2016 18:27:41 +0000
Message-ID: <13573.c205436311@nixpkgs.nixlore.dev>
In-Reply-To: <13573@nixpkgs.nixlore.dev>
References: <13573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13573#issuecomment-205436311
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working with the Tramp author for the past several days about these failures, and we've identified that the problem is somewhere in the environment that the tests are presented with, but we don't yet know what exactly.  I'm still digging into it.
