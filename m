From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: allow writable api fs
Date: Wed, 11 Dec 2019 17:25:01 +0000
Message-ID: <73467.c564648227@nixpkgs.nixlore.dev>
In-Reply-To: <73467@nixpkgs.nixlore.dev>
References: <73467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73467#issuecomment-564648227
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread thanks :slightly_smiling_face:. Updated PR description and commit message accordingly.

> BTW, do you have your config for the wireshark VPN online?

This PR in combination with https://github.com/NixOS/nixpkgs/pull/71328 lets me do something like this: https://ipfs.io/ipfs/QmVzMqS5abxDku6VSVKDg2bFqqdrwb8V69WKSYJ8kq4rHH to configure a whole internet wireguard vpn using network namespaces.
