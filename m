From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-webkit
Date: Sun, 12 Jun 2016 22:17:28 +0000
Message-ID: <16199.c225463891@nixpkgs.nixlore.dev>
In-Reply-To: <16199@nixpkgs.nixlore.dev>
References: <16199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16199#issuecomment-225463891
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, probably there should be two packages: python part and elisp part.
python part may be included into derivation of elisp part, it's good because of encapsulation.

---

But on other hand elisp better to install locally (to `~/.emacs.d/...`). So if user use e.g. `el-get` to manage elisp packages, it wold better to avoid duplication, and install just python part system-wide, and elisp locally.
