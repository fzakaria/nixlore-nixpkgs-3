From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asciidoc-full depends on Java
Date: Thu, 15 Mar 2018 00:17:55 +0000
Message-ID: <37045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `jre` is provided by the non-free `oraclejdk` on aarch64, I'm not able to install asciidoc-full or any software that requires it to create e.g. the man pages.
Can we make `enableFop` an option different from `enableStandardFeatures`?

/cc @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37045
