From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitk crashes xserver (with intel video drivers)
Date: Wed, 19 Feb 2014 08:45:40 +0000
Message-ID: <1783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1783
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scrolling in gitk crashes xserver session.

I've discovered the issue after upgrading to the 70798243a221c4cf1e9a30135d5ea7f326a7c8b2 of nixpkgs.

Searching shows similar bug in Debian: 
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=631739

Please, help!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1783
