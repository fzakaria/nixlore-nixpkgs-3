From: "TimoMeijer" <TimoMeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lightdm module: Extract greeter configuration and add theme options
Date: Sat, 28 Nov 2015 22:28:32 +0000
Message-ID: <11336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11336
X-GitHub-Login: TimoMeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've extracted the configuration for the lightdm-gtk-greeter, to potentially allow for future greeters, and making configuring them more structured.

I've also added options to being able to configure the theme of this greeter, without reimplementing the whole greeter wrapper.

This is my first pull request to this repository, so any feedback is welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11336
base-commit: 7c5100d50e5f5bf6ddb148453eedddc2ac492e7d
