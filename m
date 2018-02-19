From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Mon, 19 Feb 2018 21:24:16 +0000
Message-ID: <35127.c366806026@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-366806026
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I was using `extraOvsctlCmds` in order to tag ports so far, as well as a minor modification in network-interfaces-scripted.nix to ensure the tagged interfaces were starting after the actual ones.

This one seems much cleaner, let me try in for a couple of days (I am heavily modifying VLANs etc.) before totally approving it.
