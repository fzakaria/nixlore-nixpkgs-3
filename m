From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Fri, 09 Mar 2018 19:07:09 +0000
Message-ID: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5/bin/sbcl --help` got 0 exit code
- ran `/nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5/bin/sbcl --version` and found version 1.4.5
- found 1.4.5 with grep in /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5
- found 1.4.5 in filename of file in /nix/store/60dxbmafhmx26c0nmbpqj182innp8hqg-sbcl-1.4.5

cc @7c6f434c @tohl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36682
base-commit: c69d8bf5e606915820b30d6db8fa9dfa39766f67
