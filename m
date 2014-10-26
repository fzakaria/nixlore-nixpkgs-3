From: "sepi" <sepi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] New package: frescobaldi
Date: Sun, 26 Oct 2014 19:45:16 +0000
Message-ID: <4653.c60529421@nixpkgs.nixlore.dev>
In-Reply-To: <4653@nixpkgs.nixlore.dev>
References: <4653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4653#issuecomment-60529421
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'll just disable it for py3k. I first had to check if it actually worked at all and for this I had to jump through a couple of hoops since my root fs was quite full and qt4 and texlive were not building because of missing space. Now it's ok again :)
