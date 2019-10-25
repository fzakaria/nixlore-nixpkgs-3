From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin should support darwin
Date: Fri, 25 Oct 2019 00:52:17 +0000
Message-ID: <71689.c546156664@nixpkgs.nixlore.dev>
In-Reply-To: <71689@nixpkgs.nixlore.dev>
References: <71689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71689#issuecomment-546156664
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you should see something, my output on NixOS:

```
$ nix-env -qaP firefox
nixos.firefox-esr-52         firefox-52.9.0esr
nixpkgs.firefox-esr-52       firefox-52.9.0esr
nixos.firefox-esr-60         firefox-60.9.0esr
nixpkgs.firefox-esr-60       firefox-60.9.0esr
nixos.firefox-esr            firefox-68.1.0esr
nixos.firefox-esr-wrapper    firefox-68.1.0esr
nixpkgs.firefox-esr          firefox-68.1.0esr
nixpkgs.firefox-esr-wrapper  firefox-68.1.0esr
nixos.firefox                firefox-69.0.2
nixos.firefox-wayland        firefox-69.0.2
nixos.firefox-wrapper        firefox-69.0.2
nixos.firefoxWrapper         firefox-69.0.2
nixpkgs.firefox              firefox-69.0.2
nixpkgs.firefox-wayland      firefox-69.0.2
nixpkgs.firefox-wrapper      firefox-69.0.2
nixpkgs.firefoxWrapper       firefox-69.0.2
```
