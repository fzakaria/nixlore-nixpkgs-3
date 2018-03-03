From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosh/tmux/screen broken in NixOS 18.04
Date: Sat, 03 Mar 2018 18:59:02 +0000
Message-ID: <36247.c370171255@nixpkgs.nixlore.dev>
In-Reply-To: <36247@nixpkgs.nixlore.dev>
References: <36247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36247#issuecomment-370171255
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd update broke this due to no longer reading configs from the right place (as I understand it).

This has been addressed, and I believe was merged recently (past 24hours?) into nixpkgs--not sure if master or staging.

Looks like master: 88530e02b6fa9b5429dc09972b599e7b0a3af569

Give that a go, or wait until it hits the channel (if it hasn't).  Hope this helps!
