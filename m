From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: groff PDF driver is broken
Date: Sun, 28 May 2023 19:38:25 +0000
Message-ID: <53056.c1566241164@nixpkgs.nixlore.dev>
In-Reply-To: <53056@nixpkgs.nixlore.dev>
References: <53056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53056#issuecomment-1566241164
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing since it looks like this was fixed in #101866. Happy to reopen if I'm mistaken (but the output I get from `nix-shell --pure -p groff.out groff.perl --command 'man --troff-device=pdf man'` makes me think this is working).
