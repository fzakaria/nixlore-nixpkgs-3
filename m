From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: add missing perl dependencies for latexindent
Date: Fri, 10 May 2019 12:48:06 +0000
Message-ID: <59537.c491276726@nixpkgs.nixlore.dev>
In-Reply-To: <59537@nixpkgs.nixlore.dev>
References: <59537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59537#issuecomment-491276726
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Yes, it is needed. When doing the original #54518 I initially tried to add things manually, but there were too many needed "higher order" dependencies, so I had to go for `lib.closePropagation` there.
