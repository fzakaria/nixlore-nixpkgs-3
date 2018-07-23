From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Mon, 23 Jul 2018 09:57:29 +0000
Message-ID: <32629.c407004536@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#issuecomment-407004536
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New todo:

 - [ ] implement 'safe' `remove-references` that checks whether either target is empty or reference wasn't made
 - [ ] simplify by applying the safe variation generously
 - [ ] rebase
 - [ ] test using hydra job for this branch
