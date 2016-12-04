From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre expression broken by recent change
Date: Sun, 04 Dec 2016 13:09:21 +0000
Message-ID: <20896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20896
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing build is at http://hydra.nixos.org/build/44510551.

Eyeballing the changes between the last successful build and that one, I'm going to guess that it's the Qt refactoring that @ttuegel did that perturbed things.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20896
