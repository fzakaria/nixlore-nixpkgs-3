From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabreeze: udev rules not installed
Date: Wed, 11 Mar 2020 09:57:38 +0000
Message-ID: <82303.c597541770@nixpkgs.nixlore.dev>
In-Reply-To: <82303@nixpkgs.nixlore.dev>
References: <82303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82303#issuecomment-597541770
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the symptom, but I wonder about the underlying issue?

Following the documentation, and with a cursory glance over the [implementation](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/udev.nix#L47), I would have expected the package to work as-is.

(is there a policy for separate `udev` outputs, or udev rules in general? Or is it just "whatever works with existing code"?)
