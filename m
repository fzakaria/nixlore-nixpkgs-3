From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prune unused/unneeded/old versions of llvm
Date: Thu, 02 Aug 2018 17:22:29 +0000
Message-ID: <44372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44372
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have 8 versions of LLVM currently:

````
llvm_34
llvm_35
llvm_37
llvm_38
llvm_39
llvm_4
llvm_5
llvm_6
````

Let's get rid of the older ones where possible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44372
