From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nix Mac OS X Sierra 10.12.4] mu-0.9.18 cannot install due to pmccabe-2.6 error
Date: Thu, 06 Apr 2017 17:19:23 +0000
Message-ID: <24636.c292244698@nixpkgs.nixlore.dev>
In-Reply-To: <24636@nixpkgs.nixlore.dev>
References: <24636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24636#issuecomment-292244698
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg You can use `nix-instantiate --argstr system x86_64-darwin` to check evaluation for darwin or other platforms. That should catch simple cases like this if you don't have `allowBroken` enabled in your config.
