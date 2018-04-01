From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option broken on NixOS 18.03
Date: Sun, 01 Apr 2018 17:42:59 +0000
Message-ID: <37802.c377803697@nixpkgs.nixlore.dev>
In-Reply-To: <37802@nixpkgs.nixlore.dev>
References: <37802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37802#issuecomment-377803697
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have problems with this, however the tool runs now. Instaed, no color is displayed at all, and newlines in the description are displayed as `\n`:

```
$ nixos-option networking.firewall.enable
Value:
false

Default:
true

Description:

"Whether to enable the firewall. This is a simple stateful\nfirewall that blocks connection attempts to unauthorised TCP\nor UDP ports on this machine. It does not affect packet\nforwarding.\n"

Declared by:
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/networking/firewall.nix"
```

Info:

```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.0, channels(janne): "", channels(root): "nixos-18.03", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```
