From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangStdenv does not work
Date: Fri, 30 May 2014 19:05:34 +0000
Message-ID: <2502.c44687816@nixpkgs.nixlore.dev>
In-Reply-To: <2502@nixpkgs.nixlore.dev>
References: <2502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2502#issuecomment-44687816
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future note: Those GPT faults were from a bad memory module in my machine.  After fixing that module, I was able to rebuild _all_ of my Nix packages using `-j8`, and it succeeded as expected.
