From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Option for disabling individual special fs
Date: Wed, 07 Sep 2016 09:59:06 +0000
Message-ID: <18391.c245233370@nixpkgs.nixlore.dev>
In-Reply-To: <18391@nixpkgs.nixlore.dev>
References: <18391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18391#issuecomment-245233370
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Yeah. I use libvirt/lxc in my CI setup, so this gets tested implicitly on my end. But it would be nice to have in the official Hydra too. My setup requires nix-daemon to have access to a running libvirtd daemon though, might not be ideal for the official build setup. I haven't looked into setting up LXC without libvirt yet.
