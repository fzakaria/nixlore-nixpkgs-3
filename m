From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metasploit broken on master and on stable
Date: Thu, 15 Dec 2016 18:30:17 +0000
Message-ID: <21186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21186
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
metasploit is missing ruby. Installing ruby (2_0, 2_1, 2_2, 3_3) triggers different error messages

### Steps to reproduce
nix-env -iA nixos.msf
msfcli / msfconsole

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21186
