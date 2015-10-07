From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Propagate man pages to user profile
Date: Wed, 07 Oct 2015 11:46:58 +0000
Message-ID: <10270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10270
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment manpages are not available to the user by default, she has to duplicate the package into her profile to read them with `man <program>`. This leads to the awkward situation where you have the binary but not the manual.

It would be nice if those got propagated too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10270
