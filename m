From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: don't warn about per-interface sysctls at boot
Date: Sat, 26 Dec 2026 23:22:02 +0000
Message-ID: <607374.c8106230742@nixpkgs.nixlore.dev>
In-Reply-To: <607374@nixpkgs.nixlore.dev>
References: <607374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607374#issuecomment-8106230742
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put it there because the warning only appears for interfaces created after `systemd-sysctl` runs. `eth1` in the VM didn't trigger it, but the virtual ones do.
