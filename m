From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: Add chromecast support
Date: Wed, 27 Mar 2019 02:44:13 +0000
Message-ID: <58365.c476944586@nixpkgs.nixlore.dev>
In-Reply-To: <58365@nixpkgs.nixlore.dev>
References: <58365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58365#issuecomment-476944586
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/53184 FWIW (mostly because I like linking things together), but sounds like you're past what is useful from that :).

I frequently find chromecast programs on NixOS don't work... especially scanning support... with the firewall enabled.  #49630.  Should only need mdns support for discovery/scanning, I think :).
