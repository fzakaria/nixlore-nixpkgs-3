From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] radvd: Update to 1.13 and Convert to a Systemd Unit
Date: Wed, 02 Jul 2014 05:47:12 +0000
Message-ID: <3158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3158
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, allow the end user to configure how they want ipv6 forwarding enabled on their own devices. Don't force the preStart to enable ipv6 forwarding for all interfaces.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3158
base-commit: 25e0377e5146e138f4ebf7fa5bffabdfcbd2e6c6
