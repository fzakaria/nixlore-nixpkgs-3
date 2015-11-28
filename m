From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LiveCD: Enable to create hybrid ISO without UEFI boot
Date: Sat, 28 Nov 2015 11:21:15 +0000
Message-ID: <11316.c160277965@nixpkgs.nixlore.dev>
In-Reply-To: <11316@nixpkgs.nixlore.dev>
References: <11316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11316#issuecomment-160277965
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tk-ecotelecom There are tests for the [various mediums to boot from](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/boot.nix), but apparently your use-case wasn't covered. Do you know if there is some way this can be tested in a VM?
