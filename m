From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text 3 failing to invoke gksu
Date: Tue, 14 Mar 2017 23:03:42 +0000
Message-ID: <23816.c286589052@nixpkgs.nixlore.dev>
In-Reply-To: <23816@nixpkgs.nixlore.dev>
References: <23816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23816#issuecomment-286589052
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setuid wrappers are a bit awkward to use right now. Because the /nix/store doesn't store them they have to be installed by nixos with a systemd service. See http://nixos.org/nixos/options.html#security.setuidprograms
