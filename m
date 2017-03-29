From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs complains about missing arch-dependent data dir
Date: Wed, 29 Mar 2017 14:27:25 +0000
Message-ID: <24445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24445
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `emacs` from current `master` gives the following (non-fatal) warning:

~~~
$ emacs
Warning: arch-dependent data dir '/nix/store/9ng0phrd7gx72r2gk78lfpcav4k84sl4-emacs-25.1/libexec/emacs/25.1/x86_64-unknown-linux-gnu/': Not a directory
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24445
