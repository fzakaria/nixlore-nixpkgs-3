From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set default cpu frequency governor
Date: Tue, 16 Jul 2019 18:33:10 +0000
Message-ID: <64368.c511934270@nixpkgs.nixlore.dev>
In-Reply-To: <64368@nixpkgs.nixlore.dev>
References: <64368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64368#issuecomment-511934270
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nixos-option powerManagement.cpuFreqGovernor
Value:
null

Default:
null

Example:
"ondemand"

Description:

"Configure the governor used to regulate the frequence of the\navailable CPUs. By default, the kernel configures the\nperformance governor, although this may be overwritten in your\nhardware-configuration.nix file.\n\nOften used values: \"ondemand\", \"powersave\", \"performance\"\n"

Declared by:
  "/home/felix/.nix-defexpr/channels/nixpkgs/nixos/modules/tasks/cpu-freq.nix"

Defined by:
  "/nix/var/nix/profiles/per-user/root/channels/nixos-hardware/common/pc/laptop"
```
