From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [python+emacs packages] Update elpy environment
Date: Thu, 01 Oct 2015 11:51:23 +0000
Message-ID: <10167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10167
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add necessary runtime python and emacs-mode dependencies to have an elpy that works out of the box:
- [X] python-packages: importmagic init at 0.1.3  
- [X] python-packages: elpy 1.0.1 -> 1.9.0  
- [X] python-packages: elpy add runtime dependencies
- [X] emacs-packages: yasnippet init at 0.8.1  
- [X] emacs-packages: find-file-in-project init at 3.5  
- [X] emacs-packages: highlight-indentation init at 0.7.0  
- [X] emacs-packages: pyvenv init at 1.7  
- [X] emacs-packages: elpy init at 1.9.0  
- [X] emacs-packages: elpy add runtime dependencies on pythonpackages.elpy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10167
base-commit: 562851a0680c35ecc34e59976e2f8eabe142dca6
