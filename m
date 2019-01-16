From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2: GS plugin failed to open
Date: Wed, 16 Jan 2019 15:26:10 +0000
Message-ID: <40834.c454819441@nixpkgs.nixlore.dev>
In-Reply-To: <40834@nixpkgs.nixlore.dev>
References: <40834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40834#issuecomment-454819441
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the path `/home/nix/.nix-profile/lib/pcsx2/libGSdx-1.0.0.so` exist on your file system? If it does, have you also supplied a PS2 bios file to PCSX2?

If it does not exist, try to locate it and alter the paths in the settings dialog correspondingly.
