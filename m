From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] installer: Enable pulseaudio in all graphical iso's
Date: Thu, 21 Feb 2019 22:09:53 +0000
Message-ID: <56167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56167
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I think this would help for a good first impression for people trying out the ISO. I've never reflected over this myself. But someone I chatted with (that has never heard of NixOS before) tried it pointed this out to me.

And I agree, it's weird to ship a graphical environment without audio enabled.

###### Things done

I've built the ISO like this:
```
nix-build nixos/release.nix -A iso_graphical
```
And then I've wrote the image to an USB-stick and tried it on my thinkpad. And it works there at least.

- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56167
base-commit: e66b8d5fb1e37bcf61e1b7af2cafdb10b60e4b21
