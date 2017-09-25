From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build during evaluation
Date: Mon, 25 Sep 2017 13:15:12 +0000
Message-ID: <29774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29774
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was recently wondering why each Hydra eval of full nixpkgs now takes rougly one hour, and now I see there are apparently builds done during it.  See https://hydra.nixos.org/jobset/nixos/gcc-7#tabs-errors  (the branch only has a couple lines of changes when compared to master)

- [ ]  find the culprit

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29774
