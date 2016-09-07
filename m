From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xcode-wrapper fails because of non-existing path
Date: Wed, 07 Sep 2016 08:28:24 +0000
Message-ID: <18389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18389
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to build some package that uses xcode-wrapper and it fails with:

```
Error: /Applications/Xcode.app/Contents/Developer/Applications/iOS Simulator.app/Contents/MacOS/iOS
Simulator does not exist. Check that XCode is installed.
```

I do have XCode installed and I have the file `/Applications/Xcode.app/Contents/Developer/Applications/Simulator.app/Contents/MacOS/Simulator` - so it is `Simulator` instead of `iOS Simulator`.

I have XCode `Version 7.3.1 (7D1014)` installed running on El Capitain 10.11.6 (15G31)
### Steps to reproduce

I ran into this in a quite specific setup and sadly I lack the insight to produce some minimal setup to reproduce this.
## Technical details
- System: El Capitain 10.11.6 (15G31) / XCode `Version 7.3.1 (7D1014)
- Nix version: 1.11.4
- Nixpkgs version: 16.09pre90369.202d9e2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18389
