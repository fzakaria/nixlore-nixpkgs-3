From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: Add option to build with GTK3
Date: Thu, 07 May 2015 11:43:56 +0000
Message-ID: <7743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7743
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone care about GTK3 as much as I do?
Because, you know, pixel-perfect scrolling is awesome, I enjoy it every single time I use zathura and I miss it so much in my web browser!

So, this PR makes Firefox build with GTK3 in a pretty straightforward way. To be honest, I have no idea what is the status of GTK3 support in Firefox right now, there is a [huge tracker](https://bugzilla.mozilla.org/show_bug.cgi?id=627699) but it is hard to tell what is expected to work. I definitely have a problem with themes, Oxygen is not being applied (that’s probably #5053) and there is another strange thing: all the popup menus are black.

Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7743
base-commit: 8ea440b59bd27148680dc8cd847d59d29996ebeb
