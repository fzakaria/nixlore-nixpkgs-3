From: "wolverian" <wolverian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs package should build with Cocoa on OSX
Date: Mon, 17 Aug 2015 09:27:00 +0000
Message-ID: <9292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9292
X-GitHub-Login: wolverian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing `emacs` on OS X doesn't install a graphical (i.e. toolkit) version at all as far as I can see. The `--with-ns` option to Emacs's `./configure` would enable the Cocoa toolkit GUI. 

I know the macport version of emacs is available as a separate package. I don't think that's a reason not to enable Cocoa in the `emacs` package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9292
