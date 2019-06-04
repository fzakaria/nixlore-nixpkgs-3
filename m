From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/undervolt: correct description of numerical input
Date: Tue, 04 Jun 2019 18:17:08 +0000
Message-ID: <62659.c498784593@nixpkgs.nixlore.dev>
In-Reply-To: <62659@nixpkgs.nixlore.dev>
References: <62659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62659#issuecomment-498784593
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the temperature targets also be negative integers? 

Also, what does a value of "-2" represent? 2V? .2V (aka 2 decivolt)? 2 arbitrary steps on some scale? Would be nice to get that documented as well. (Same with temperature, probably in degrees Celsius, but would be nice to get that explicit as well)
