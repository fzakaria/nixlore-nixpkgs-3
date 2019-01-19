From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild still doesn't degrade well
Date: Sat, 19 Jan 2019 10:46:38 +0000
Message-ID: <54302.c455769343@nixpkgs.nixlore.dev>
In-Reply-To: <54302@nixpkgs.nixlore.dev>
References: <54302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54302#issuecomment-455769343
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you could try setting `connect-timeout` in `/etc/nix/nix.conf` to a certain number, e.g., I use something like 10 for 10-second timeouts.
