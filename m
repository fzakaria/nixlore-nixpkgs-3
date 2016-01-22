From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.nameservers should specify exactly what goes into resolve.conf
Date: Fri, 22 Jan 2016 17:34:10 +0000
Message-ID: <12550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12550
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current implementation appends name servers into resolve.conf, this leaves a machine vulnerable to DNS poisoning as servers pushed from an ISP are also being consulted.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12550
