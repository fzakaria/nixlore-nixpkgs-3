From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: scdaemon built with gnupg21 crashes on startup
Date: Wed, 15 Mar 2017 19:41:33 +0000
Message-ID: <20484.c286856252@nixpkgs.nixlore.dev>
In-Reply-To: <20484@nixpkgs.nixlore.dev>
References: <20484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20484#issuecomment-286856252
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only tested it on a machine without xcode so that was without pinentry, but I'm pretty sure `libusb1` was the problem.
