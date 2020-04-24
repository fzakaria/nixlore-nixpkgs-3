From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cri-o: share registries with nixos/containers
Date: Fri, 24 Apr 2020 06:06:24 +0000
Message-ID: <85916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85916
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/cri-o/cri-o/blob/master/docs/crio.conf.5.md#crioimage-table

> CRI-O reads its configured registries defaults from the system wide containers-registries.conf(5) located in /etc/containers/registries.conf. If you want to modify just CRI-O, you can change the registries configuration in this file. Otherwise, leave `insecure_registries` and `registries` commented out to use the system's defaults from /etc/containers/registries.conf.

cc @adisbladis @saschagrunert @vdemeester

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85916
base-commit: 5afaf77e58f04fb948111c7be172c50cbfd38f91
