From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/containers: move libpod to nixos/podman
Date: Fri, 24 Apr 2020 05:37:16 +0000
Message-ID: <85914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85914
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libpod.conf` is Podman specific config, similar to `crio.conf` and CRI-O.

I didn't bother with a rename as it's only a couple of days old.

cc @adisbladis @saschagrunert @vdemeester

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85914
base-commit: 3fe7332383518244afb5edd443ed12e1e321cdaa
