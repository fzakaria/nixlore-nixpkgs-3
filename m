From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: fix gcc 7.3 support
Date: Sun, 25 Feb 2018 03:14:20 +0000
Message-ID: <35420.c368279480@nixpkgs.nixlore.dev>
In-Reply-To: <35420@nixpkgs.nixlore.dev>
References: <35420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35420#issuecomment-368279480
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After I run `nox-review` on a linux machine with more than 60GB `/tmp`, it passed. It turns out even 10GB space may not be enough to build `libreoffice`.
Ok, so I will try to go for `0.9.9a2`, and test if things like `libreoffice` and `slop` still work.
