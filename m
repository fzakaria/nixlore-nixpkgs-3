From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.optionalString should accept null in addition to booleans
Date: Thu, 22 Sep 2016 15:50:14 +0000
Message-ID: <18841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18841
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the pattern of `optionalString (cfg.localAddress != null)`

as used in b9df84cd4f6b70bdfa395a91dbf3d712adc7e18d
seems repetive

i believe null should be accepted just as true/false are

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18841
