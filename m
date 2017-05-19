From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: splix: Is `DISABLE_JBIG=1` still needed?
Date: Fri, 19 May 2017 19:35:52 +0000
Message-ID: <25929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25929
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note that the `splix` package sets `DISABLE_JBIG=1` in
`makeFlags`.[(1)] OpenPrinting.org says [(2)] that the reason to
disable "JBIG" is patent concerns, that disabling it removes support
for many printers, and that "The patent will expire on April 4, 2012".
Given the last, need we still disable this feature?

[(1)]: <https://github.com/NixOS/nixpkgs/blob/8e462995ba6deaeec9fd6dc6d3b9a110c08e5955/pkgs/misc/cups/drivers/splix/default.nix#L14>
[(2)]: <https://openprinting.org/driver/splix/license>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25929
