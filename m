From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod shouldn't pull in emacs by default
Date: Thu, 16 Oct 2014 22:36:27 +0000
Message-ID: <4561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4561
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc-mod can happily be used as a library only or with other text editors: pulling in emacs by default seems excessive and I believe it is only to bytecompile the ghc-mod mode, which is again useless if we don't plan to use it with emacs

I wonder if making emacs non-default or splitting ghc-mod into two (with and without emacs) expression would not be a better choice.

cc maintainers: @ocharles @bluescreen303 @kosmikus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4561
