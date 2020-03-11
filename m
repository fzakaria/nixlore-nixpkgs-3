From: "tpanum" <tpanum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Wed, 11 Mar 2020 15:36:01 +0000
Message-ID: <52411.c597704196@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-597704196
X-GitHub-Login: tpanum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people seeking a solution to the `Allowed IPs = 0.0.0.0/0` problem, the newer `networking.wg-quick.interfaces` seems to be working flawlessly.
