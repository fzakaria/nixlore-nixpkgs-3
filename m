From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages without X dependencies
Date: Tue, 03 Nov 2015 21:02:05 +0000
Message-ID: <10811.c153487093@nixpkgs.nixlore.dev>
In-Reply-To: <10811@nixpkgs.nixlore.dev>
References: <10811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10811#issuecomment-153487093
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and `emacsNoxPackages = emacsPackagesGen emacs24-nox emacsNoxPackages` gives you a package set compiled with the no-X-emacs.
