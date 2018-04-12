From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminus not found by fontconfig in 18.03
Date: Thu, 12 Apr 2018 19:05:08 +0000
Message-ID: <38017.c380912219@nixpkgs.nixlore.dev>
In-Reply-To: <38017@nixpkgs.nixlore.dev>
References: <38017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38017#issuecomment-380912219
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, `fc-match Terminus` returns nothing, but `sudo fc-match Terminus` gives the correct font files. Same issue with `pkgs.profont`
Issue both in 17.09 and now in 18.03.
