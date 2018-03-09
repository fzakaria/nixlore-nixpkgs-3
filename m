From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qutebrowser: 1.1.1 -> 1.1.2
Date: Fri, 09 Mar 2018 18:06:47 +0000
Message-ID: <36679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36679
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/qutebrowser -h` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/qutebrowser --help` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/..qutebrowser-wrapped-wrapped -h` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/..qutebrowser-wrapped-wrapped --help` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/.qutebrowser-wrapped -h` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/.qutebrowser-wrapped --help` got 0 exit code
- found 1.1.2 with grep in /nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2
- found 1.1.2 in filename of file in /nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2

cc @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36679
base-commit: 36fd5663722ee504049bce543df7bc8a5092c0ef
