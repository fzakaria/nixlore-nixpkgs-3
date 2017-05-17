From: "nocoolnametom" <nocoolnametom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZNC service config options cannot set the Bitlbee control channel '&bitlbee'
Date: Wed, 17 May 2017 23:31:57 +0000
Message-ID: <25874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25874
X-GitHub-Login: nocoolnametom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Bitlbee control channel does not begin with a hash ('&bitlbee').  Because all network channels are automatically prefixed with a hash there is no option to allow this value to be given for a network in the current ZNC service configuration.

## Technical details

* System: NixOS: 17.03.1160.f2c4af4e3b (Gorilla)
* Nix version: 1.11.8
* Nixpkgs version: 17.03.1160.f2c4af4e3b
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25874
