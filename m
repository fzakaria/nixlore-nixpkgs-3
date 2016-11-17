From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SANE and OpenGL modules conflictingly set LD_LIBRARY_PATH
Date: Thu, 17 Nov 2016 01:35:06 +0000
Message-ID: <20489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20489
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently started getting this error message from `nixos-rebuild`
on my laptop:

> error: The unique option \`environment.sessionVariables.LD_LIBRARY_PATH' is defined multiple times, in \`/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/hardware/sane.nix' and \`/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/hardware/opengl.nix'.

The laptop runs NixOS version `17.03pre94694.fa4167c (Gorilla)`, according to `nixos-version`. My
desktop computer, which runs the same version of NixOS, does not
appear to be affected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20489
