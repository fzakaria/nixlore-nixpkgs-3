From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yandex-disk: fix bash-completion, add long description
Date: Thu, 05 Dec 2013 10:43:21 +0000
Message-ID: <1330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1330
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bashCompletion created 'have1' file in the current directory occasionally. this
patch fixes it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1330
base-commit: e5b0867492dad10e331ff622780f0e4d2fe5f7bf
