From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: @handle in lib/maintainers.nix must be a github username
Date: Tue, 06 Sep 2016 08:00:02 +0000
Message-ID: <18352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18352
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For sake of communication, handle used in [lib/maintainers.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix) should be the handle of person behind his/hers contribution on github.com.

This is the first step of implementing https://github.com/NixOS/nixpkgs/issues/13602 and showed up as a problem in https://github.com/NixOS/nixpkgs/issues/18209 .

I'd like @NixOS/nixpkgs-committers to address this in `master` branch, I'll write a script that checks if this rule is respected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18352
