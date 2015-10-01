From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages: importmagic init at 0.1.3
Date: Thu, 01 Oct 2015 10:16:06 +0000
Message-ID: <10071.c144687035@nixpkgs.nixlore.dev>
In-Reply-To: <10071@nixpkgs.nixlore.dev>
References: <10071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10071#issuecomment-144687035
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe I should bundle one PR with explicit commits:
- 1. adding missing runtime dependencies on elpy's python package (importmagic here + autopep8, etc...)
- 2. Updating elpy's python packages derivation to update it to latest version (1.9.0)
- 3. Add the missing runtime dependencies.
- 4. Add the emacs-modes...
