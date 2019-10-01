From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AppCenter for Pantheon desktop with our Flatpak backend
Date: Tue, 01 Oct 2019 22:30:32 +0000
Message-ID: <70214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70214
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elementary's AppCenter will use Flatpak in the future for their packages.

https://twitter.com/DanielFore/status/1179086985299779585
https://github.com/elementary/appcenter/issues/1076

Since we support Flatpak, we would be able to support AppCenter.

If we support PackageKit, it would even be possible to install Nix packages with AppCenter. (Needs https://github.com/NixOS/nixpkgs/issues/21230) In that case native Nix packages should be preferred.

I think AppCenter would be perfect for elementary's Pantheon desktop and we should support it (if possible). That way we would also be able to install all Apps from their store and even pay the developers. It would be great to be able to pay-what-you-want even for native Nix packages installed with AppCenter!

@worldofpeace what do you think?

Related to https://github.com/NixOS/nixpkgs/issues/58161

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70214
