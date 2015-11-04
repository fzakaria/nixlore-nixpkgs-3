From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Wed, 04 Nov 2015 08:06:50 +0000
Message-ID: <10804.c153627750@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-153627750
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22 That's what I did also. I put it inside `/etc/wpa_supplicant.conf` and then started the `wpa_supplicant` pointing to that service. Also tried stopping the `wpa_supplicant.service` and restarting it.
