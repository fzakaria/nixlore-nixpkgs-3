From: "osmano807" <osmano807@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert firmware-linux-nonfree to fix broken Ath10k/QCA9377 wlan adapters [18.09]
Date: Fri, 28 Dec 2018 23:55:45 +0000
Message-ID: <52645.c450445000@nixpkgs.nixlore.dev>
In-Reply-To: <52645@nixpkgs.nixlore.dev>
References: <52645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52645#issuecomment-450445000
X-GitHub-Login: osmano807
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to only downgrade your firmware, but keep the other updates?

For my QCA9377, I just created a new package derivation [like this](https://gist.github.com/osmano807/8b8e9b37043007c68c4cbfb69ee3e562) with the latest firmware-5.bin. Hacky, but works.
