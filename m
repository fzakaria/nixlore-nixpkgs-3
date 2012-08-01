From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build --run-env broken?
Date: Wed, 01 Aug 2012 14:25:21 +0000
Message-ID: <79.c7428703@nixpkgs.nixlore.dev>
In-Reply-To: <79@nixpkgs.nixlore.dev>
References: <79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79#issuecomment-7428703
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cool, thanks.
I tried with bash before (as I recognized shopt as a bash option), but that didn't set SHELL.
manually setting SHELL does the trick.
