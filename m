From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd does not start when listenAddresses is set to an bridge interface
Date: Mon, 03 Nov 2014 17:40:09 +0000
Message-ID: <4748.c61516374@nixpkgs.nixlore.dev>
In-Reply-To: <4748@nixpkgs.nixlore.dev>
References: <4748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4748#issuecomment-61516374
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman ah ok bad example then, or maybe systemd is just fixing all Linuxen :wink:.

Actually, I wonder if this shouldn't be the default setting? Is there a problem with `sshd` always starting only after all network interfaces are created? I suppose the delay could be large with VPN tunnels or something along those lines?
