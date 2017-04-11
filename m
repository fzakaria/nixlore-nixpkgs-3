From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Add nm-openvpn to the networkmanager group
Date: Tue, 11 Apr 2017 02:46:19 +0000
Message-ID: <24813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24813
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to satisfy the polkit restriction limiting org.freedesktop.NetworkManager.* dbus messages to members of that group.

Should help with #24806

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24813
base-commit: 5d5c0d590f35934bab23aadc2e1d8d6b6b2118b0
