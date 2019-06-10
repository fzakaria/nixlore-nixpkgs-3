From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: 0.19.4 -> 0.20.0
Date: Mon, 10 Jun 2019 09:56:52 +0000
Message-ID: <62845.c500360647@nixpkgs.nixlore.dev>
In-Reply-To: <62845@nixpkgs.nixlore.dev>
References: <62845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62845#issuecomment-500360647
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice cleanups as well! Could you please run the relevant ```pre``` and ```post``` hooks from the various phases as well?

Also, are you sure that ```tzdata``` isn't needed a proper buildInput?
