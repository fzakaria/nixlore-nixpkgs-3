From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] act: init at 0.1.3
Date: Fri, 27 Dec 2019 11:34:27 +0000
Message-ID: <76536.c569251890@nixpkgs.nixlore.dev>
In-Reply-To: <76536@nixpkgs.nixlore.dev>
References: <76536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76536#issuecomment-569251890
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. I previously made derivation for this package https://github.com/NixOS/nixpkgs/pull/70615, but it was my first nixpkg and I had problems with go build that I could not solve. I think my pr needs to be closed if this merged.

@filalex77 what do you think about adding lines https://github.com/NixOS/nixpkgs/pull/70615/files#diff-5d25eadc3de349ea58152f9721a8296aR16-R18 ? I took them from act Makefile.

@Lassulus can you please review this pr?
