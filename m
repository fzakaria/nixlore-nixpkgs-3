From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] socat: Update from 1.7.2.4 to 1.7.3.0, fixes a possible denial of service attack
Date: Sun, 25 Jan 2015 10:49:35 +0000
Message-ID: <5951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5951
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

socat: Update from 1.7.2.4 to 1.7.3.0, fixes a possible denial of service attack
(CVE Id pending), improves SSL client security, and provides a couple of bug and
porting fixes.

Among new features, socat now enables OpenSSL server side use of ECDHE ciphers,
providing PFS (Perfect Forward Secrecy) when using Elliptic Curves.

http://www.dest-unreach.org/socat/doc/CHANGES

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5951
base-commit: 15b6886aedabe4bf788ffa1bb63c0d8eff426ccf
