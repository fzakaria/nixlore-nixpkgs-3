From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpg compatibility issues with password-store
Date: Sat, 14 Mar 2015 14:19:55 +0000
Message-ID: <6808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6808
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a big problem with `pass` ("password-store") and gpg, which seems to be related to gpg version incompatibilities. I reported to the password-store ML and we debugged the problem.

From what I can see, password-store calls GPG2.0.26 while my gpg version is 2.1.2.

[Here](http://lists.zx2c4.com/pipermail/password-store/2015-March/001410.html) is the ML archive thread, ~~whereas [this]() is the mail where we found out.~~ (Mail not in the archives yet)

---

How can I debug this even further/fix this? Shall I override the `pass` package to use my gnupg version? Shall I file an update for the `pass` package?

How can we force `pass` to use the installed gnupg version? Or: can we actually do this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6808
