From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enrich PATH of networkmanager dispatcher
Date: Thu, 26 Apr 2018 10:03:20 +0000
Message-ID: <39468.c384584920@nixpkgs.nixlore.dev>
In-Reply-To: <39468@nixpkgs.nixlore.dev>
References: <39468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39468#issuecomment-384584920
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After lurking the irc channel, I successively discovered `systemctl edit` and `systemctl cat` which lead me to kinda understand the nixos systemd stuff using overrides (should definitely be in the doc). I fixed my problem with: https://github.com/NixOS/nixpkgs/pull/39142
