From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Unable to migrate VMs between 2 NixOS hosts due to different qemu-kvm paths
Date: Mon, 28 Jan 2019 14:18:05 +0000
Message-ID: <22791.c458148393@nixpkgs.nixlore.dev>
In-Reply-To: <22791@nixpkgs.nixlore.dev>
References: <22791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22791#issuecomment-458148393
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have been fixed a while (>1-2 years) ago and I checked some machines and emulator is correctly set to `/run/libvirt/nix-emulators/qemu-kvm`.
