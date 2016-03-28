From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r8168: init at 8.041.01
Date: Mon, 28 Mar 2016 18:10:55 +0000
Message-ID: <14274.c202513228@nixpkgs.nixlore.dev>
In-Reply-To: <14274@nixpkgs.nixlore.dev>
References: <14274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14274#issuecomment-202513228
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking on kernel 4.5 due to missing NETIF_F_ALL_CSUM (renamed to NETIF_F_CSUM_MASK, per https://lwn.net/Articles/667786/). I'll look into making a patch or disabling for 4.5.
