From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fglrx compatible Xorg
Date: Fri, 20 May 2016 15:28:57 +0000
Message-ID: <15583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15583
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugly as hell proposition in the spirit of moving things forward
- Adds an attribute xorgFglrxCompat which should be kept in line with what
  the fglrx kernel module supports.
- Overrides the attribute xorg with this one if "ati_unfree" is being
  used.

Would make #12420 mergable without distressing end users.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15583
base-commit: f6f5c185ca533e52b6f0e4042971e039775dd970
