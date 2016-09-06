From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: fix 'man -H' not finding groff
Date: Tue, 06 Sep 2016 02:50:56 +0000
Message-ID: <18333.c244838079@nixpkgs.nixlore.dev>
In-Reply-To: <18333@nixpkgs.nixlore.dev>
References: <18333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18333#issuecomment-244838079
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reset the author field

Aww I don't get to merge or signoff patches all that often in FOSS so this was supposed to be my first good one :/

Well, thanks regardless :)

@groxxda I've just noticed preconv is also missing it's hard path in man-db (to the groff package as well)... Haven't people encountered issues with man pages using other encodings? It's really strange this issue hasn't come up... I would have expected dozens of packages to need manual processing of the man pages to combat this without preconv doing it automatically.
