From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: override ghc containers version?
Date: Wed, 28 Jun 2017 17:05:21 +0000
Message-ID: <25045.c311724491@nixpkgs.nixlore.dev>
In-Reply-To: <25045@nixpkgs.nixlore.dev>
References: <25045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25045#issuecomment-311724491
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot override `containers` in any meaningful way (other than patching a newer version into the source code of `ghc` itself). It's a core package that's part of the compiler, and using any other version than that one is not possible, in general.
