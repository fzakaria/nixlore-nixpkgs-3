From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: game dev tycoon doesn't work
Date: Wed, 03 Jan 2018 11:29:16 +0000
Message-ID: <33218.c354990886@nixpkgs.nixlore.dev>
In-Reply-To: <33218@nixpkgs.nixlore.dev>
References: <33218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33218#issuecomment-354990886
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko Are you sure that adding another environment variable is the right way of fixing steam?

Can't we stop relying on environment (LD_LIBRARY_PATH or whatever) for finding libraries altogether? Can we build regular /usr/lib as other distribution do and have glibc look there?
