From: "setaphyte" <setaphyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM starts slowly when noto-fonts-cjk is installed
Date: Wed, 27 Jan 2016 18:21:11 +0000
Message-ID: <12648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12648
X-GitHub-Login: setaphyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On unstable, when noto-fonts-cjk is added to fonts, GDM displays a blank screen for several minutes before the greeter appears. Sometimes the greeter doesn't start, and the "Something has gone wrong" screen appears instead. This issue does not occur when using SDDM or LightDM, or with any other noto-fonts packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12648
