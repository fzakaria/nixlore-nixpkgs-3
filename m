From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make hardware.enableAllFirmware enable *all* firmware
Date: Tue, 02 Apr 2019 14:14:44 +0000
Message-ID: <58509.c479015988@nixpkgs.nixlore.dev>
In-Reply-To: <58509@nixpkgs.nixlore.dev>
References: <58509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58509#issuecomment-479015988
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. Maybe it would be a good idea to put all firmware under `pkgs.firmware.*`, such that we can include all attributes of it directly, instead of having to list each one of them here. This would also make it future-proof, when new firmware is added.
