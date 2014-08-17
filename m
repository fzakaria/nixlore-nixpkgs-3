From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-hakyll: allow building hakyll with GHC 7.6.3
Date: Sun, 17 Aug 2014 07:02:57 +0000
Message-ID: <3639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3639
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this pull request is pretty horrible and I'd rather never see it merged.  I'm posting it here in case others have a need for it, and also to start a discussion on how we intend to deal with packages that break, like `hakyll`, when we upgrade other parts of the system, in this case `pandoc`.

Is the answer that one of them just doesn't work until the respective authors upgrade them both to work together?  Or do we maintain hacks like this one to allow Nix users to install both packages in the meantime?  I'm not sure, since this is certainly some ugly territory I had to venture into here.

Pinging @cstrahan @peti and @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3639
base-commit: 4d8ee7d8cb2a96deb8b952bc8c80c87911460c4f
