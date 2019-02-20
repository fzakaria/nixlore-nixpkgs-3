From: "kmaragon" <kmaragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting network-manager.service breaks plasma-nm of running session
Date: Wed, 20 Feb 2019 06:49:27 +0000
Message-ID: <52984.c465448057@nixpkgs.nixlore.dev>
In-Reply-To: <52984@nixpkgs.nixlore.dev>
References: <52984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52984#issuecomment-465448057
X-GitHub-Login: kmaragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably an upstream issue. I landed here because I am having the same problem on a different distro but still plasma. It's more annoying in my case though because it seems that closing and re-opening the laptop lid effectively causes a nm restart. So I can only reconnect to wifi/VPN via nmcli until I log out of KDE and log back in.
