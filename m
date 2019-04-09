From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash vs bashInteractive not discoverable
Date: Tue, 09 Apr 2019 11:27:19 +0000
Message-ID: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just spent a few hours debugging a weird bash prompt, before I noticed the terminal was running `bash` instead of `bashInteractive`. Maybe `/etc/profile` could print a warning if the user tries to run `bash` interactively?


### Steps to reproduce

run bash instead of bashInteractive by accident.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59209
