From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord: 0.0.5 -> 0.0.8 [backport to release-18.09]
Date: Wed, 16 Jan 2019 01:48:14 +0000
Message-ID: <54018.c454620232@nixpkgs.nixlore.dev>
In-Reply-To: <54018@nixpkgs.nixlore.dev>
References: <54018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54018#issuecomment-454620232
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @worldofpeace ! Right before posting this comment version 0.0.8 came out, breaking Discord yet again... Hurray... :(

:rofl: Yeah that isn't very friendly for us

> and removing the paxmark line to master and backported that to this PR

The paxmark line with removed in https://github.com/NixOS/nixpkgs/commit/1b146a8c6f55b23981c3817d8346f95bb3a799fe#diff-ec90eee065c44b72c6000faa6d9078c2 so you'll have to add a commit here to remove it.
