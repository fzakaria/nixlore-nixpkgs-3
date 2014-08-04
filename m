From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox-image: Make the image size configurable
Date: Mon, 04 Aug 2014 09:35:55 +0000
Message-ID: <3454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3454
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this commit looks big is just the indentation. The only thing added is the `virtualbox.baseImageSize` option, and its use in `preVM`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3454
base-commit: 7eb93f944b3c3f57369d9efdba0c8eef8f89e866
