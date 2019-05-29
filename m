From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delete NIXOS_EXTRA_MODULE_PATH environment variable?
Date: Wed, 29 May 2019 12:35:01 +0000
Message-ID: <62116.c496917411@nixpkgs.nixlore.dev>
In-Reply-To: <62116@nixpkgs.nixlore.dev>
References: <62116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62116#issuecomment-496917411
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the use case by the OC is not fixed currently. Overlays have no effect on `nixosTests` https://github.com/NixOS/nixpkgs/issues/50301
