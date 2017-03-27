From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is linuxPackages.perf dependable on non-NixOS hosts?
Date: Mon, 27 Mar 2017 09:59:59 +0000
Message-ID: <24382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24382
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: Is it safe to use the package `linuxPackages.perf` in Nix expressions that will run on non-NixOS Linux hosts (for example Ubuntu or RHEL)?

My concern is that perf may interface with the kernel using an unstable private interface and be sensitive to the exact running kernel version i.e. be an impure dependency that will be prone to breakage.

Great if that is not a problem in practice but I don't have the platforms available to test with so I am looking for crowdsourced wisdom...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24382
