From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: Disable the hidden closed-source Hotword module by default
Date: Tue, 16 Jun 2015 15:17:22 +0000
Message-ID: <8358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8358
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I go to chrome://voicesearch/ I can see that the closed-source Hotword Shared Module was installed without my permission. This module is hidden from the extension list and is allowed to record audio without any permission or notification.

This is way too surprising, unexpected (and some would say unacceptable) behavior for an open-source project. We should disable it by default.

See: https://code.google.com/p/chromium/issues/detail?id=491435
Also: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=786909
And: https://news.ycombinator.com/item?id=9724409

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8358
