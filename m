From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd service: Move mutable configs to /var
Date: Tue, 22 Dec 2015 12:50:14 +0000
Message-ID: <11809.c166609632@nixpkgs.nixlore.dev>
In-Reply-To: <11809@nixpkgs.nixlore.dev>
References: <11809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11809#issuecomment-166609632
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You write libvirt configs either with virt-manager in the GUI or using virsh possibly even from remote machines, you don't touch them by hand generally so they technically are state. If there was the possibility to configure everything via a nixos module the situation would maybe be different but there are hundreds of possible configuration options..
