From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim_configurable: change source to mercurial and update to 7.3-999
Date: Sun, 26 May 2013 21:45:54 +0000
Message-ID: <563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vim release is rarely updated, but it receives official patches from time to time. Currently it is at patch 999(coincidence?). 

Well some vim plugins don't work with unpatched vim, and there isn't any way to get archive of all patches, you can just download every patch separately and apply them.

But! They also have(official) source on mercurial repo, with tags for every patch, so we why not use that ;)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563
base-commit: afe180f74c01107832090bc00242939d2ffdf427
