From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager[496]: <error> [1450947554.023776] [nm-modem.c:532] ppp_stage3_ip_config_start(): (ttyUSB2): error starting PPP: (1) Could not find "pppd" binary
Date: Thu, 24 Dec 2015 09:55:16 +0000
Message-ID: <11922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11922
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't connect through the usb 3g modem.
That message appears in the log while NetworkManager trying to connect .
ppp package is installed.
nix-env -q => ppp-2.4.7

ModemManager is running.
usb_modeswitch is runned also.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11922
