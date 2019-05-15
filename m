From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: External state leaking into the Nix enviornment: binfmt_misc
Date: Wed, 15 May 2019 09:57:21 +0000
Message-ID: <61537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61537
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See: https://github.com/NixOS/nixpkgs/pull/61245#issuecomment-491885339

`binfmt_misc` causes "it works on my machine" issues. 

A potential solution would be to patch the kernel to be able to disable disable binfmt_misc for certain processes. 

cc @matthewbauer @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61537
