From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add namespace support to Wireguard module
Date: Mon, 21 Oct 2019 10:26:06 +0000
Message-ID: <71510.c544452350@nixpkgs.nixlore.dev>
In-Reply-To: <71510@nixpkgs.nixlore.dev>
References: <71510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71510#issuecomment-544452350
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on nixos-unstable (cherry-picked onto `1c40ee6fc44f7eb474c69ea070a43247a1a2c83c`). 

I am successfully using this PR to spawn a wireguard device with the socket end in a "physical" namespace, and the interface end in the "init" namespace as described [here](https://www.wireguard.com/netns/#the-new-namespace-solution).
