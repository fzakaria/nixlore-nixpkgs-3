From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add Solfege, an ear training program
Date: Thu, 06 Jun 2013 17:41:15 +0000
Message-ID: <597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mornfall: I hope you don't mind that I took your solfege patch from https://github.com/NixOS/nixpkgs/pull/583. In addition to your patch, I've fixed a few instances of /usr/bin/ and bumped solfege to the latest version. The latest version needs the txt2man utility, so I've added that too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597
base-commit: bc409a6e00c5ac691d5e632402fd06bb70a8f24a
