From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-shell from a user account
Date: Tue, 06 Feb 2018 15:49:12 +0000
Message-ID: <5712.c363464828@nixpkgs.nixlore.dev>
In-Reply-To: <5712@nixpkgs.nixlore.dev>
References: <5712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5712#issuecomment-363464828
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhairavah can you do a `df -h` to check whether a drive is full? Might be the one containing `/run/user`, or `/nix[/store]`.

Since the perl code was removed in nix `2.0`, it doesn’t make sense to improve the error message for `1.11`.
