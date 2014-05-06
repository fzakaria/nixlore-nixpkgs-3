From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should make-wrapper.sh reset the extraFlagsArray?
Date: Tue, 06 May 2014 08:13:20 +0000
Message-ID: <2537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2537
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that make-wrapper.sh generates application wrappers that add extraFlagsArray flags to the invocation.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L75

Is this not a problem if extraFlagsArray gets set accidentally? Just wondering.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2537
