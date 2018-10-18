From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM gone in 18.09?
Date: Thu, 18 Oct 2018 12:40:59 +0000
Message-ID: <47760.c430993087@nixpkgs.nixlore.dev>
In-Reply-To: <47760@nixpkgs.nixlore.dev>
References: <47760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47760#issuecomment-430993087
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this help?

```
nixos-option services.upower.enable
Value:
true

Default:
false

Example:


Description:

"Whether to enable Upower, a DBus service that provides power\nmanagement support to applications.\n"

Declared by:
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/hardware/upower.nix"

Defined by:
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/plasma5.nix"
```
