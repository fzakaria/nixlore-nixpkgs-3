From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mattermost: add build number
Date: Fri, 23 Feb 2018 20:38:49 +0000
Message-ID: <35422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35422
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] built and tested on NixOS
- [x] verified "nixpkgs-4.7.2" appears on the "About Mattermost" page

I'm generally not excited about the way Mattermost needs an external specification of the `BUILD_NUMBER` to get the version in there, but, if we are going to build the package from source, we need to get the version number in there. Since we have our own way of building this package (we don't use the provided Makefile) and to disambiguate our version from the official source release, I prefixed the build number with "nixpkgs-".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35422
base-commit: 49b7fc390826f85e5d746fa4b66454e10862a410
