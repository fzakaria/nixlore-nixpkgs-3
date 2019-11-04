From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstrace: init at 0.4.3.2
Date: Mon, 04 Nov 2019 15:51:25 +0000
Message-ID: <72747.c549416780@nixpkgs.nixlore.dev>
In-Reply-To: <72747@nixpkgs.nixlore.dev>
References: <72747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72747#issuecomment-549416780
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

double-thumbs up @c0bw3b. I noticed it didn't actually need ncurses or json as it worked just fine without those. But being able to build it using gcc8 is a big win.
I've soaked your changes and added them to the commit with you as a co-author.
