From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [backport] corebird: drop discontinued package and replace with cawbird
Date: Wed, 02 Oct 2019 22:25:55 +0000
Message-ID: <70287.c537707455@nixpkgs.nixlore.dev>
In-Reply-To: <70287@nixpkgs.nixlore.dev>
References: <70287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70287#issuecomment-537707455
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace So what to do then? Revert the merge of #70168, fix the PR and then backport it + the release notes?

The release notes and the alias fix need to be on master.
So I recommend closing this an opening a PR to master.
I'll then backport all the commits manually :+1:
