From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rtl8821au: update for Linux 5.0
Date: Tue, 23 Apr 2019 07:18:56 +0000
Message-ID: <60072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60072
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've upgraded to NixOS 19.03 and this was the only issue.
This change is simple enough, but the lack of a version change upstream puts this in the same spot as the [rtl8814au driver](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/rtl8814au/default.nix). The nixpkgs manual doesn't seem to contain a policy for this - is it even a problem?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60072
base-commit: 0a4cd28f84ed85eec38b0fc53f2b2079a13da2f2
