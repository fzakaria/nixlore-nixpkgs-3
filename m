From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Sat, 24 Sep 2016 21:16:35 +0000
Message-ID: <18803.c249388114@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-249388114
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am against this change.

We can write programs in any language with only basic functions and primitives. But we can also use libs and make our code easier to use and read. The same thing is with `mkEnableOption`. If it's hard for you to use it -- don't use it, but please don't think that everyone is like you. Learn nix and start write better nix code.
If we are talking about newbies then we must deprecate any use of any lib in any language, because "it will be hard for them to read and understand the code!". That's pretty dumb reason.
