From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [rdy] fetchFromGitLab: escape "repo" parameter
Date: Sun, 30 Sep 2018 08:15:29 +0000
Message-ID: <46027.c425703436@nixpkgs.nixlore.dev>
In-Reply-To: <46027@nixpkgs.nixlore.dev>
References: <46027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46027#issuecomment-425703436
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was fixed in https://github.com/NixOS/nixpkgs/pull/46487/commits/c3612b97e625ad0d70c6ba56d191bcb9a403f44c#r220576764. One should now add an extra attribute "group" to address this. I don't know if this has a gitlab meaning but it solves the problem. closing.
