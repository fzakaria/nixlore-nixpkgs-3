From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant: nl80211: Failed to open /proc/sys/net/ipv4/conf/p2p-dev-wlp4s0/drop_unicast_in_l2_multicast: No such file or directory
Date: Sat, 17 Aug 2019 15:58:43 +0000
Message-ID: <40089.c522249400@nixpkgs.nixlore.dev>
In-Reply-To: <40089@nixpkgs.nixlore.dev>
References: <40089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40089#issuecomment-522249400
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rapofran I have resolved this by disabling the p2p device.
