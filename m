From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slim: Blank screen after logging in and out twice
Date: Tue, 23 Apr 2013 07:12:58 +0000
Message-ID: <483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I do the following:
- Boot NixOS
- Log in (I'm using the default display manager -- slim?)
- Log out
- Log in
- Log out

Then I don't see another login screen, and instead see either:
- A blank screen, slightly blue-ish, with the cursor showing, or
- One of the virtual text consoles (i.e. the X server doesn't even start again).

I tested this with nixpkgs 43dfc29 (April 22) and nixos 7a71320 (April 21), and also saw the same behaviour when trying out https://github.com/NixOS/nixpkgs/pull/471 .

My Xorg.0.log doesn't have anything that catches my attention: http://pastebin.com/HngSYbeY .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483
