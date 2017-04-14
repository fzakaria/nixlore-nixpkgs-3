From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UDP Port Forwarding in the Nat Module
Date: Fri, 14 Apr 2017 12:21:08 +0000
Message-ID: <24894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24894
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should there be an ability to specify UDP port forwarding in the nat module? https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/nat.nix

It would necessitate an extra property in the forwarding list specification, like `protocol = "udp"`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24894
