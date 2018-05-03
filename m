From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual says nixos-install won't prompt for root password if mutableUsers is false, but 18.03.132217 is asking for root password
Date: Thu, 03 May 2018 10:26:23 +0000
Message-ID: <39915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39915
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On new installation of nixos 18.03 c56ebaba1b0

I have set `users.mutableUsers = false`.

Upon `nixos-install`. It's asking for the root password.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39915
