From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add roccat-tools and libgaminggear dependency
Date: Fri, 28 Sep 2018 19:58:58 +0000
Message-ID: <47493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47493
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this package along with `libgaminggear` laying around since [June 2016](https://gist.github.com/aszlig/3a01c0c23254a68c2be4c6df59e26862) and basically just did the setup for the ROCCAT device once and never touched it again since then. However, I got requests from other users who might need this, so I decided to finally upstream it along with using the latest versions.

The change here should be non-controversal and it's mainly here to check with ofborg for possible other platforms that `libgaminggear` might work on, because I only have access to x86 machines at the moment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47493
base-commit: b862d82b79aa7c2adc9c1db12b32ea69e4fc34c6
