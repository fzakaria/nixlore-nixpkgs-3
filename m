From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager-applet does not prompt for wifi passphrase when selecting a new network
Date: Mon, 16 Apr 2018 01:00:54 +0000
Message-ID: <38967.c381452902@nixpkgs.nixlore.dev>
In-Reply-To: <38967@nixpkgs.nixlore.dev>
References: <38967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38967#issuecomment-381452902
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a `configuration.nix` to reproduce this in QEMU? Perhaps with [`mac80211_hwsim`](https://wireless.wiki.kernel.org/en/users/drivers/mac80211_hwsim).
