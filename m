From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagescan: init at 3.59.2
Date: Mon, 30 Sep 2019 15:53:59 +0000
Message-ID: <69894.c536627330@nixpkgs.nixlore.dev>
In-Reply-To: <69894@nixpkgs.nixlore.dev>
References: <69894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69894#issuecomment-536627330
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh, that sucks. I'm against calling this package `utsushi` (as `imagescan` is both more descriptive and googling `epson imagescan` yields by far more results than `epson utsushi`). Though the main executable is called `utsushi`, which again isn't very consistent.
Also, I have no clue as to why the existing packages uses the epson sources if it __does not__ ship with the epson proprietary plugins (which seems to be the case?).
