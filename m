From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Identical outputs despite different outputHashes?
Date: Fri, 09 Aug 2019 23:54:17 +0000
Message-ID: <66409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66409
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem as a screenshot so that the colour of `nix-diff` can be seen:

![image](https://user-images.githubusercontent.com/399535/62814490-7a2b3180-bb11-11e9-9a10-6d367fb9a013.png)

Here it says that the two `.drv`s have different `outputHash`es. But when `nix-store -r`'d, the they return the same file.

Is that expected?

Or is our reproducibility being subverted by Cabal revisions somehow?

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66409
