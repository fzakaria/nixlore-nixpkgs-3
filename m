From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc7: 7.4.0 -> 7.5.0
Date: Fri, 06 Dec 2019 09:53:13 +0000
Message-ID: <73561.c562507732@nixpkgs.nixlore.dev>
In-Reply-To: <73561@nixpkgs.nixlore.dev>
References: <73561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73561#issuecomment-562507732
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a conditional we should get rid of. However, it's mostly some python packages that rebuild so hydra should get through those pretty quickly.
