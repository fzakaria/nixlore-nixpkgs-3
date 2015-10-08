From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: recoll rclimg filter does not work
Date: Thu, 08 Oct 2015 11:01:47 +0000
Message-ID: <10286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10286
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `rclimg` filter in `share/recoll/filters` directly references `/usr/bin/perl/` and hence does not work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10286
