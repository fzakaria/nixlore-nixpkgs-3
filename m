From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: new option for specifying `printers.conf` declaratively.
Date: Wed, 15 Mar 2017 03:57:17 +0000
Message-ID: <23684.c286634338@nixpkgs.nixlore.dev>
In-Reply-To: <23684@nixpkgs.nixlore.dev>
References: <23684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23684#issuecomment-286634338
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This latest version with the symlink seems to also play well with cups and its behavior is closer to what's usually done by nixos. It will even backup a previous non-declarative version of the configuration to cups's standard backup location.
