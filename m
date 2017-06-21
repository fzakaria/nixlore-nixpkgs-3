From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The LLVM man pages change is miserable
Date: Wed, 21 Jun 2017 23:02:39 +0000
Message-ID: <26756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26756
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build a rust package right now on master and because sqlalchemy changed recently, I'm rebuilding sphinx, LLVM, rustc, and a few other things in between. Can we default man pages to being off until this gets handled properly?

What prompted this is that the sphinx build is failing for reasons I haven't figured out yet, so now I can't do my rust work...

Edit: I'm on Darwin, running against latest master at https://github.com/NixOS/nixpkgs/commit/5cbc6ca9bb63f939dab2c2c82a63d72f1f30d9b7

cc @dtzWill @LnL7 @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26756
