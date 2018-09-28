From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add GNOME Flashback support
Date: Fri, 28 Sep 2018 02:36:35 +0000
Message-ID: <47451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47451
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have already packaged GNOME Flashback in #44689, but, we still need a NixOS module to be actually able to run it.

Thanks to [upstream sessions](https://github.com/NixOS/nixpkgs/pull/43992), it is much easier now: see https://github.com/jtojnar/nixpkgs/commits/flashback. Though, we might want to allow enabling Flashback independently from `gnome3` module. Additionally, the upstream session files, unlike the original [packaging effort](https://github.com/NixOS/nixpkgs/pull/26528), do not allow to be easily combined with other window managers like XMonad.

There are also some fixes needed from https://github.com/NixOS/nixpkgs/pull/44497

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47451
