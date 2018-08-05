From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] appimagekit: init at 20180727
Date: Sun, 05 Aug 2018 19:55:34 +0000
Message-ID: <44520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44520
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@matthewbauer mentioned in https://github.com/matthewbauer/nix-bundle/blob/master/appimagetool.nix that he couldn't build it via nix, I thought I'd give it a try myself. Took quite some work, indeed.

###### Things done

- [X] It builds.
- But I have not tested that the runtime works outside of NixOS, it's likely to need some more patching.

But I feel it's better to contribute this now, as opposed to fermenting this patch in my local branch till I feel like continuing this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44520
base-commit: b909d807b1e73daafc276c801e464c328c097b94
