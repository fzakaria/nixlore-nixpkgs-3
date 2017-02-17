From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: souper -> latest (using LLVM 4.0)
Date: Fri, 17 Feb 2017 21:30:50 +0000
Message-ID: <22920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22920
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[souper](https://github.com/google/souper) was recently updated to use LLVM 4.0, which is rather good news for my use cases.  Can we update our version to use this?

It also seems they now [more strongly prefer their own KLEE fork](https://github.com/google/souper/commit/ec1f999b5ce28d556d2a813516eb83b1be0c4967) so perhaps we should switch to using that as well?

@taktoa (maintainer)--LMK your thoughts and if you want to tackle it or want me to (I'd probably get to it this weekend).

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22920
