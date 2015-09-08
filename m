From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clean up the nixos option tree
Date: Tue, 08 Sep 2015 15:31:45 +0000
Message-ID: <9726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9726
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a guideline on where to put new options?

I can find categories like `ec2`, `gnu`, `qtPlugins` and `zramSwap` in the option root, on the same level as e.g. `hardware`, `nix` and `lib`.

Apart from fulltext option search it is hard to find anything in the current structure.
I’m all for flat hierachies, mind you, but designed systematically.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9726
