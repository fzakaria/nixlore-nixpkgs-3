From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cocoapods needs update to 1.6.0
Date: Fri, 08 Feb 2019 21:32:50 +0000
Message-ID: <55458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55458
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[Cocoapods v1.6.0](https://github.com/CocoaPods/CocoaPods/releases/tag/1.6.0) is out and should be updated in nixpkgs.

I tried updating it myself but when running the `./update` script, `bundler` tells me I can't write to the system RubyGems and prompts for my password. I'll file this as a separate ticket because this is concerning.

/cc @peterromfeldhk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55458
