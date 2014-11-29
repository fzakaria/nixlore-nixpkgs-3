From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: add a version of curl which knows where to find ca-bundle.crt
Date: Sat, 29 Nov 2014 20:50:12 +0000
Message-ID: <5182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5182
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, we use curl to download the ca-bundle itself. This is why we can't add ca-bundle support to curl by default. This patch adds a different version of curl with new attribute name. I used this version to perform https:// downloads.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5182
base-commit: 895b4665288f6c02d70a117eb71208d38ec871a9
