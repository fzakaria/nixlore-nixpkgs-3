From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] connman: 1.37 -> 1.38
Date: Sat, 28 Mar 2020 09:31:18 +0000
Message-ID: <83473.c605419045@nixpkgs.nixlore.dev>
In-Reply-To: <83473@nixpkgs.nixlore.dev>
References: <83473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83473#issuecomment-605419045
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's definitely a good idea @romildo . I created an option for the package and I think it works - tested with my own `nixos-config`. I've added some TODOs regarding network-manager+connman, see last commit. BTW This my first contribution to nixos' modules :).
