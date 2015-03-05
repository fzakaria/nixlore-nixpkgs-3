From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Test if hibernation works
Date: Thu, 05 Mar 2015 14:55:05 +0000
Message-ID: <6679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6679
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to https://github.com/NixOS/nixpkgs/pull/6675 . This hibernates and resumes properly now, but doesn't reconnect to the backdoor after resume. I have no idea how to fix it; it seems like /dev/ttyS0 is somehow broken after resume. @edolstra ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6679
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
