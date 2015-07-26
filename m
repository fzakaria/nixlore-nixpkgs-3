From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Include recipe for building vagrant box
Date: Sun, 26 Jul 2015 10:03:28 +0000
Message-ID: <8998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8998
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vagrant is a useful way to try out nixos, making it as simple as 

```
vagrant init zimbatm/nixos-14.12-x86_64
vagrant up`
```

on any platform.

There already is a working recipe for building a Vagrant box: https://github.com/zimbatm/nixbox. It would be great to integrate the recipe into `nixpkgs`. Also it would be useful if nix boxes were built automatically with any release. Does that seem like something that should fit into nixpkgs?

Previous discussion on the mailing list: http://lists.science.uu.nl/pipermail/nix-dev/2015-July/017718.html

I'm interested but won't have time to work on this short term, but I'm creating this issue to track progress.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8998
