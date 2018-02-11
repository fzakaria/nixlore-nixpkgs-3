From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: treewide: use https addresses where possible
Date: Sun, 11 Feb 2018 10:28:02 +0000
Message-ID: <34836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34836
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my social circle, it's considered slightly inpolite to use http instead of https addresses. :-) Therefore I thought to give rewriting of all http addresses in the nixpkgs repository a go, just as an experiment; the result can be found in pull request #30906.

(I'm not trying to start a religious war and don't particularly care. Of course the issue is not really an issue for NixOS since we verify sha256sums. Still we could gain street creds if we could proclaim that "NixOS doesn't contain a single http link".)

The referenced pull request is too large to review and test, see the discussion over there. I appreciate any pointers on how we could go on. The script I used to rewrite http addresses to https addresses after a positive check is online: https://github.com/luga-ev/website/blob/master/rewrite-http-to-https.pl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34836
