From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Delete all usages of module_init_tools and remove the package
Date: Fri, 22 Apr 2016 08:49:38 +0000
Message-ID: <14888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14888
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the package is obsolete and superseded by `kmod`. Also I think it doesn't handle LZMA-compressed modules which leads to bugs like #14885.

Just kill it.

I compiled `pcmciautils` (one of the affected packages) but other than that, I haven't tested this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14888
base-commit: f1675d9137f97d125a0bfbc5977b1b4778b78629
