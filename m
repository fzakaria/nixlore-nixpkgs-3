From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] phrasendrescher: 1.0 -> 1.2.2b
Date: Fri, 09 Mar 2018 15:59:59 +0000
Message-ID: <36661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36661
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/bin/pd -h` got 0 exit code
- ran `/nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b/bin/pd -h` and found version 1.2.2b
- found 1.2.2b with grep in /nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b
- found 1.2.2b in filename of file in /nix/store/sifsd5n9sni7d35b32w3n8xm44yg56dd-phrasendrescher-1.2.2b

cc @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36661
base-commit: d065a50336ae33d88c8db0f69f3df4ef6f648351
