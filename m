From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Mon, 10 Sep 2018 17:54:04 +0000
Message-ID: <35355.c420002694@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-420002694
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me remind you that after this was reverted the ALSA module is now broken by default. If you don't want to revert the original change, let's make a warning at the very least. See #46490.
