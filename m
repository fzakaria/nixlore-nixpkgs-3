From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jq: build with oniguruma for regex support
Date: Sat, 07 Nov 2015 06:21:49 +0000
Message-ID: <10855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10855
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed `jq` earlier and was playing around with it, but found that some of its included functions make it fail and complain about not being compiled with the required libraries. With that hint and using [the homebrew formula](https://github.com/Homebrew/homebrew/blob/master/Library/Formula/jq.rb) as a loose reference, this fixed the issue for me.

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10855
base-commit: 0b516052e84c1d9cb48410d127b9cb87d7c213eb
