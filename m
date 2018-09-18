From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: fix mtime impurity
Date: Tue, 18 Sep 2018 06:24:48 +0000
Message-ID: <46812.r156217484@nixpkgs.nixlore.dev>
In-Reply-To: <46812@nixpkgs.nixlore.dev>
References: <46812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46812#pullrequestreview-156217484
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the defualt unpackPhase with `srcs` will do this automatically.
