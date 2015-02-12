From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update gnupg21 package to gpg-2.1.2
Date: Thu, 12 Feb 2015 15:54:04 +0000
Message-ID: <6315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6315
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the gnupg21 package to gpg-2.1.2.

Unfortunately when building it, gcc gets rebuild on my machine (why the hell?), so I'd prefer someone telling me either how to build it without building the world or someone else testing it (_nice smile_).

I did this because the actually used version (2.1.1) is a development version which shouldn't be used...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6315
base-commit: 1907ca8a2aaa51d3e6910bb086dd75efffa81a6b
