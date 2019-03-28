From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: insecure GnuTLS on darwin
Date: Thu, 28 Mar 2019 11:28:32 +0000
Message-ID: <58481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58481
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin has been using old GnuTLS version due to [some issues](https://github.com/NixOS/nixpkgs/commit/d6454e6a1), but that means it's vulnerable...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58481
