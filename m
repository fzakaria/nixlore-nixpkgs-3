From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Purer darwin stdenv
Date: Fri, 10 Jan 2014 15:38:09 +0000
Message-ID: <1485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1485
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we have issues with builds on darwin due to impurities, especially because there are some significant differences between OSX versions. We should strive to make our darwin stdenv as pure as possible, even up to the libc if possible (it is open-source)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1485
