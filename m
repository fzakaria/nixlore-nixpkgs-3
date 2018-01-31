From: "nonsequitur" <nonsequitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating GRUB menu [?] takes far longer on 17.09ish (on EC2) than I remember
Date: Wed, 31 Jan 2018 16:09:48 +0000
Message-ID: <23878.c361981509@nixpkgs.nixlore.dev>
In-Reply-To: <23878@nixpkgs.nixlore.dev>
References: <23878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23878#issuecomment-361981509
X-GitHub-Login: nonsequitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, the activation scripts always hangs for about 15 minutes (!)
at step `updating GRUB 2 menu...`

#### Hardware
Desktop home server
Mainboard: Gigabyte Z68MA-D2H-B3
CPU: Intel Core i5-2500K, 3.30GHz


#### nix-info
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.60, NixOS, 17.09pre-git (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-git-66b4de7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Is there anything I can do to help debugging this?
