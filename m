From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe can't load module: modules.dep missing on linuxManualConfig
Date: Mon, 28 Jan 2019 13:26:53 +0000
Message-ID: <40485.c458131199@nixpkgs.nixlore.dev>
In-Reply-To: <40485@nixpkgs.nixlore.dev>
References: <40485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40485#issuecomment-458131199
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason linuxManualConfig doesn't seem to install modules as well, like my /nix/store/hjxp4dbgzzhqdxb9kncd15rxwn51f637-linux-4.19.0-mptcp_v0.94.1/lib/modules/4.19.0/kernel is empty while the the module.dep etc lists many modules.
