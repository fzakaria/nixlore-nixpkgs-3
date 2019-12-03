From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: seq imported from ELPA while already provided by Emacs
Date: Tue, 03 Dec 2019 20:11:07 +0000
Message-ID: <73346.c561336404@nixpkgs.nixlore.dev>
In-Reply-To: <73346@nixpkgs.nixlore.dev>
References: <73346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73346#issuecomment-561336404
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using a locally patched nixpkgs to remove those seq dependencies, but the solution suggested here by @adisbladis is so much better that I went ahead and implemented it. Please @terlar can you also take a look at the PR to see if it resolves things for you? For me the breakage was pretty severe, so easy to notice (the `dashboard` package did not work; so I saw the problem at startup).
