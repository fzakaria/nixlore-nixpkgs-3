From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: docker-credential-helpers
Date: Sun, 15 Dec 2019 23:07:44 +0000
Message-ID: <75726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75726
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

docker-credential-helpers is a suite of programs to use native stores to keep Docker credentials safe.

**Metadata**

* ~~homepage URL:~~ (same as source)
* source URL: https://github.com/docker/docker-credential-helpers
* license: mit
* platforms: unix, linux, darwin

Please note that `docker-credential-helpers` contains multiple programs:

* `docker-credential-osxkeychain`
* `docker-credential-pass`
* `docker-credential-secretservice`
* ~~`docker-credential-wincred`~~ (Windows specific)

These might want to be shipped as independent packages

Some of them are platform specific while others like `docker-credential-pass`, should work on both darwin (https://github.com/docker/docker-credential-helpers/pull/169), linux and BSDs as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75726
