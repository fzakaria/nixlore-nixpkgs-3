From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: roaming laptop: network proxy configuration
Date: Fri, 21 Jul 2017 05:27:10 +0000
Message-ID: <27535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27535
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Is there a way to setup nixos to automatically choose the right proxy based on the network it is on? I have nixos installed on my laptop which I use

- on work network which has a proxy
 - on home network where there is no proxy

I have so far been modifying

    networking.proxy.default

and doing

    nixos-rebuild switch

each time I switch network.

What is the right way to handle changing proxy configuration in nixos?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27535
