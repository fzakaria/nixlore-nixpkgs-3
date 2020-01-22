From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.1.2 -> 7.4.0-exp1 (python 3)
Date: Wed, 22 Jan 2020 13:28:40 +0000
Message-ID: <74195.c577181555@nixpkgs.nixlore.dev>
In-Reply-To: <74195@nixpkgs.nixlore.dev>
References: <74195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74195#issuecomment-577181555
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the update to Python3 was rather premature. I still experience regular crashes under Python3 that have not been fixed yet i.e. Tribler/tribler#5069. I would for now recommend to go back to version 7.3.2 under Python2 before we hit the next stable release in March.
