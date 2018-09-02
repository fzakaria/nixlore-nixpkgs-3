From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [emacs-packages]: Any need for outdated find-file-in-project anymore or should drop it?
Date: Sun, 02 Sep 2018 08:25:28 +0000
Message-ID: <45937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45937
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My all-day emacs workflow includes heavy usage of find-file-in-project, thus i have it on my standard package set for `emacsWithPackages`. This packages is a nice wrapper over fs search utilities like `ag`, `fd` and so on. However, i noticed that my installation always fetches the outdated version (3.5) we have in `emacs-packages.nix` and not the one from `melpa-generated.nix` or `melpa-stable-generated.nix`. Thus i wanted to ask if we still need this extracted package anymore?

cc @ttuegel, @Mic92, @oxij

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45937
