From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It's not clear to me how to update go packages made with go2nix
Date: Fri, 03 Mar 2017 01:04:10 +0000
Message-ID: <23416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23416
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to try to update `etcd` to 3.1.2 this evening. I clone the `etcd` repo, follow the instructions in the `go2nix` readme. I get no errors during the process, but then when I transport the `deps.nix` it generated to nixpkgs, the `etcd` build fails. It's clear that there was some successful `go2nix` process that generated the current `etcd` expression, because the current version works fine, but there's no indication of what that process is, and I don't know how to derive it automatically.

I'm using the example of `etcd` but it's obviously broader than that, since I've encountered other go projects in the past that needed to be massaged a bit before `go2nix` would give me a proper dependency set.

cc @offlinehacker @kamilchm who are closest to the specific examples at hand

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23416
