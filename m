From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Mon, 04 Feb 2019 08:41:47 +0000
Message-ID: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://discourse.nixos.org/t/deploying-docker-containers-declaratively/693

https://github.com/NixOS/nixpkgs/issues/37553 https://github.com/NixOS/nixpkgs/pull/26075

Related to https://github.com/NixOS/nixpkgs/pull/26075 but the implementation is less general; this one just offers an interface to run containers as systemd units from pre-existing Docker images.

cc @copumpkin 

TODO:

- [x] NixOS tests
- [x] Documentation
- [x] Environment vars
- [x] Publishable ports
- [x] Volume mounts
- [x] Log driver option, systemd/journald logging integration
- [x] override UID/GID, workdir, entrypoint, cmd
- [x] systemd unit generator

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55179
base-commit: baf6ba553f729f063359a59ceb54de11328e0aba
