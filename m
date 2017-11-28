From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/fwupd: prevent build during evaluation
Date: Tue, 28 Nov 2017 14:11:34 +0000
Message-ID: <32142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The fwupd module is trying to obtain list of files inside the package causing build during evaluation. See: https://github.com/NixOS/nixpkgs/pull/30252#discussion_r153038794

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32142
