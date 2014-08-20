From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add Linux Stopmotion application
Date: Wed, 20 Aug 2014 21:10:47 +0000
Message-ID: <3698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3698
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the Linux Stopmotion application (for creating stop-motion animation movies) and its dependencies.

I had to add a (tiny) patch to make stopmotion work (with uvccapture). Latest Ubuntu (14.04) has stopmotion v0.7.2 which doesn't need the patch, but Arch Linux has v0.8.0 but no patch(!). I'm guessing their version don't work with uvccapture, but I haven't verified it yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3698
base-commit: facb810bcc741751856fc894477a6aa933c58b37
