From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support network-namespace based wireguard vpn setup [feature request]
Date: Sun, 16 Dec 2018 23:35:23 +0000
Message-ID: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At https://www.wireguard.com/netns/, the wireguard documentation recommends as the top option a vpn setup based on a network user-namespace, rather than routing. It would probably require some integration with other services - for example, variants of the wpa_supplicant and dhcpcd services that run inside the network namespace.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52411
