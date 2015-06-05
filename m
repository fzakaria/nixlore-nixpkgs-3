From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotNET packages
Date: Fri, 05 Jun 2015 09:58:57 +0000
Message-ID: <7955.c109243350@nixpkgs.nixlore.dev>
In-Reply-To: <7955@nixpkgs.nixlore.dev>
References: <7955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7955#issuecomment-109243350
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this commit is responsible for this: https://github.com/NixOS/nixpkgs/commit/d6cbb061e3bb5d2a93196a4543cfbd7c2359bd84

We'll need to remove etc/ when merging with master
