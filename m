From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-modules: darwin configuration-common
Date: Mon, 11 Apr 2016 20:43:09 +0000
Message-ID: <14609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14609
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  ## \- [ ] Linux
- Reconfigure OpenGL/CL related packages to propagate the necessary
  framework dependencies.
- Disable tests on all versions of c2hs so package sets such as LTS
  releases work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14609
base-commit: a2aec04abcd0887f073355b7cb63641fa4b42a51
