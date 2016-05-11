From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes default pager environment
Date: Wed, 11 May 2016 22:57:13 +0000
Message-ID: <13470.c218614592@nixpkgs.nixlore.dev>
In-Reply-To: <13470@nixpkgs.nixlore.dev>
References: <13470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13470#issuecomment-218614592
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem with sdkman (here)[http://unix.stackexchange.com/questions/271844/sdkman-is-missing-less-r-command-on-nixos]. The answer suggests that a common practice is to expect PAGER to be an executable with no options. Why is this closed if PAGER is still set to less -R?
