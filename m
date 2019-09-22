From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regressions due to patchelf: 0.9 -> 0.10
Date: Sun, 22 Sep 2019 06:45:26 +0000
Message-ID: <69213.c533854717@nixpkgs.nixlore.dev>
In-Reply-To: <69213@nixpkgs.nixlore.dev>
References: <69213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69213#issuecomment-533854717
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the patchelf upgrade #58715 caused this and also some other issues: https://github.com/NixOS/nixpkgs/commit/41af38f3728bd64b80721c44ed1fb019978cbc1b#commitcomment-35178328  though I still fail to understand why/how.
