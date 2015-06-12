From: "Pamelloes" <Pamelloes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchShebangs doesn't patch files with dos newlines
Date: Fri, 12 Jun 2015 22:04:00 +0000
Message-ID: <8317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8317
X-GitHub-Login: Pamelloes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent several hours today trying to determine why patchShebangs was missing some critical files. Turns out they had dos newlines. While changing the newlines in the files directly (my current solution) works well enough, it would be much better if the script would be able to handle the dos newlines directly.

I have tested and can repeat this on OS X 10.10.4 running nixpkgs unstable. I might test on a nixos machine later—I will edit with the results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8317
