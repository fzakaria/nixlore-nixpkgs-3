From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Sat, 17 Nov 2018 00:03:59 +0000
Message-ID: <49703.r176022504@nixpkgs.nixlore.dev>
In-Reply-To: <49703@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#pullrequestreview-176022504
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it would make sense to add an assertion that checks for any `nvidiaxx` values in the driver list and error out with the corresponding equivalent config after this change.
