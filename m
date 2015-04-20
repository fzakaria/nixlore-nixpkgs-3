From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passwd doesn't set the password in the installer.
Date: Mon, 20 Apr 2015 17:12:15 +0000
Message-ID: <7489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7489
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you type two different passwords in the installer, you are told so, but if you then manually run passwd, it claims to update the password but doesn't.

I've been  bitten by this a few times now: the screensaver kicked in during an install and I wasn't sure whether I typed enter or space, so I typed something else the second time, assuming I could rerun passwd...

Not a problem if you know (rerunning the installer fixes it), but a pita if you don't.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7489
