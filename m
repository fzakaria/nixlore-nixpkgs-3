From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hypothesis: incorrect sha256
Date: Sat, 23 Mar 2019 02:37:17 +0000
Message-ID: <58159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58159
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I find that the committed sha256 for `pythonPackages.hypothesis` source (using `fetchFromGitHub`) of `03l4hp0p7i2k04arnqkav0ygc23ml46dy3cfrlwviasrj7yzk5hc` is incorrect, and results in a build failure on my machine. If I update it to the suggestion (`0pjdw85asspavq0fhl0pfgkg3ndg08fvc158g2cqb6ddymi3i2rz`) it builds and works fine.

This sounds like something that Hydra (or someone else) would have seen already, so it is probably important that I am seeing this on (several separate) armv7l machines. Is differing hashes on armv7 a thing??

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58159
