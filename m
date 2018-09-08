From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: xserver.displayManager: use slim for automatic logins
Date: Sat, 08 Sep 2018 21:31:12 +0000
Message-ID: <46396.c419674176@nixpkgs.nixlore.dev>
In-Reply-To: <46396@nixpkgs.nixlore.dev>
References: <46396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46396#issuecomment-419674176
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is merged (I don't have a strong opinion about it), it should be backported to 18.09 because it can be a pain to debug/fix NixOS tests if the basic test setup is different between master and 18.09.
