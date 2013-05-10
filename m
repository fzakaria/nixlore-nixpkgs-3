From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefoxWrapper: Add libcanberra gtk module to firefox
Date: Fri, 10 May 2013 00:54:54 +0000
Message-ID: <513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libcanberra is a simple abstract interface for playing event sounds. 

I don't know if this implementation is correct, but i got warnings without libcamberra while starting firefox(on debian running nix), so including libcamberra as gtk module fixes that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513
base-commit: 76d685d34718253bd7e3cc40fd6cecb24ab88268
