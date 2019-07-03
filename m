From: "heronhaye" <heronhaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keybase out of date, KBFS severely out of date
Date: Wed, 03 Jul 2019 13:28:56 +0000
Message-ID: <64248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64248
X-GitHub-Login: heronhaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi, I'm a Keybase developer and some of our users reported that the Nix packages were out of date.

Keybase 4.1.0 was released a while ago, so I believe these need to be updated: https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/security/keybase.

Additionally, the KBFS nix should point to the new remote, `github.com/keybase/client` with `subPackages = [ "go/kbfs/kbfsfuse" "go/kbfs/kbfsgit/git-remote-keybase" ]`, and be on the same version as the other packages (4.1.0).

Please let me know if you have any questions, happy to answer! Thanks.

### Steps to reproduce
N/A


## Technical details
N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64248
