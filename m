From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde plasma5 networkmanager applet disappears after suspend
Date: Tue, 28 Mar 2017 07:28:28 +0000
Message-ID: <24401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24401
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

after suspend the network-manager applet in plasma5/kde disappears


### Steps to reproduce

* suspend
* resume
* search for nm applet
* log out
* log in
* its back

## Technical details
```
$ nixos-version 
17.09pre104410.65593e6 (Hummingbird)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24401
