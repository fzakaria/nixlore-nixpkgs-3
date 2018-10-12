From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rmilter should not be enabled with Rspamd by default
Date: Fri, 12 Oct 2018 01:08:14 +0000
Message-ID: <48011.c429170759@nixpkgs.nixlore.dev>
In-Reply-To: <48011@nixpkgs.nixlore.dev>
References: <48011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48011#issuecomment-429170759
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bet, that I found it ;)
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/rmilter.nix#L55

I feel it  can be safely defaulted to `false` (at least in master)

@fpletz @samueldr folks, what your thoughs about this?
