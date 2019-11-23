From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beegfs is broken
Date: Sat, 23 Nov 2019 23:28:35 +0000
Message-ID: <73998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73998
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on https://github.com/NixOS/nixpkgs/issues/72828, I noticed beegfs is marked as broken and unfree. Even when I flip the necessary bits, I can't get the kernel module to compile.

@markuskowa, you seem to have added it, but marked it as broken in August. Do you still use it somewhere? Otherwise, I'd propose to remove it.

Also cc @Mic92.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73998
