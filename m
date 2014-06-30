From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x-updates status
Date: Mon, 30 Jun 2014 21:19:09 +0000
Message-ID: <3147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3147
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of changes is getting stabilized in x-updates. Most build disturbances were caused by major freetype update (due to header changes; including security fix, BTW). 

The only confirmed failures I currently know are `php53` and `thunderbird`, but there are thousands of aborted jobs as usual. **I again ask for their restart.** (And I quite hate having to ask for it all the time, but I don't like merging half-blindly to master.)

My system is running most of the changes for many days now, so most of Linux stuff probably is fine; but still, some may like to test beforehand, so that's why this notice.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3147
