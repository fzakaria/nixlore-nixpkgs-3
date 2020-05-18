From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: console.extraTTYs has no effect
Date: Mon, 18 May 2020 18:35:36 +0000
Message-ID: <88085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88085
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

82e1d0c8b1b removes any effects of `console.extraTTYs`, so it now has no effect. We should just remove this option, or replace it with a warning.

/cc @rnhmjoj @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88085
