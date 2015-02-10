From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gcc fails to build on OS X
Date: Tue, 10 Feb 2015 21:59:34 +0000
Message-ID: <6148.c73793090@nixpkgs.nixlore.dev>
In-Reply-To: <6148@nixpkgs.nixlore.dev>
References: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148#issuecomment-73793090
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tel `nix-shell '<nixpkgs>' -A gcc` will put you in a shell for `gcc-wrapper`, which requires a fully-built `gcc`. Try `nix-shell '<nixpkgs>' -A gcc.cc` instead.
