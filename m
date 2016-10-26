From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] influxdb: make v1.0.2 default, remove 0.13
Date: Wed, 26 Oct 2016 12:43:07 +0000
Message-ID: <19888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19888
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was surprised not getting the latest version, when pulling influxdb.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  ## \- [x] NixOS

@zimbatm Is the old version still needed? Breaking changes are not to bad for the new version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19888
base-commit: e66bd723eec040e2a766854afb253d3d92568ee6
