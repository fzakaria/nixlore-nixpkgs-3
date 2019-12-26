From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Traefik 2.0
Date: Thu, 26 Dec 2019 00:15:25 +0000
Message-ID: <76518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76518
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Traefik is a microservice oriented reverse proxy written in Go.
It configures itself by container labels from docker/other provider or  from text files.
It does TLS termination and can fetch certs from let's encrypt automatically.

A nixOS module to add configuration to the file backend (similar to the nginx ones) seems easy to implement.

Traefik 1.0 is currently packaged ([module](https://github.com/NixOS/nixpkgs/blob/dd0a47e7ae2f6f33298c61f75aff2652e0a2f6d6/nixos/modules/services/web-servers/traefik.nix), [package](https://github.com/NixOS/nixpkgs/blob/69d58ee24506e2b3b5aff347ae3b0791110340ec/pkgs/servers/traefik/default.nix))

Traefik 2.0 is NOT backwards compatible

A package for 2.0 (not source built) has been written up by @ljani [here](https://github.com/NixOS/nixpkgs/issues/41378#issuecomment-541453536)

**Metadata**

* homepage URL: https://docs.traefik.io/
* source URL: https://github.com/containous/traefik
* license: MIT
* platforms: linux, darwin, freebsd, openbsd, windows

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76518
