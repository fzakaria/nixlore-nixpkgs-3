From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libnatspec.x86_64-darwin can't find libiconv
Date: Mon, 16 Apr 2018 21:43:05 +0000
Message-ID: <39017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39017
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With recent changes to libiconv, libnatspec should be able to find libiconv. Something is going wrong in the setup-hook, causing this build failure:

https://hydra.nixos.org/build/72732451/nixlog/1

/cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39017
