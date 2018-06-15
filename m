From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Fri, 15 Jun 2018 18:47:13 +0000
Message-ID: <42075.c397710531@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397710531
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The native steam client should be possible by adding steam-runtime-native to the FHS environment IIRC.
I can't tell one way or another if the external emulators work, I do know they download and I can log in, but adding any games to the menu is either impossible or impossible to show, there are no error messages, just no action.

Sorry, I guess I pushed a somewhat broken commit in my excitement.
