From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gsasl doesn't build on x86_64-linux
Date: Mon, 02 Mar 2020 12:03:18 +0000
Message-ID: <81511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81511
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`gsasl` is broken in `nixpkgs` on `x86_64-linux`. It appears to build fine on `x86_64-darwin`.

See build log here:

https://gist.github.com/dhess/7c4fc54634eef603b75258f03642ec02

**To Reproduce**

Using `nixpkgs` 34296980d1b35ad40752fe9330f9814ba2186428:

nix-build default.nix -A gsasl --arg system \"x86_64-linux\"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81511
