From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mongodb: fix ssl by upgrading 3.4.22 -> 3.4.24
Date: Tue, 25 Feb 2020 14:47:01 +0000
Message-ID: <81027.c590902481@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027#issuecomment-590902481
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted the ssl fix commit and updated the version from 3.4.22 -> 3.4.24 which fixes the ssl error. So 3.4.24 compiles now on darwin. Lastly, I also rebased the branch on master to fix merge conflict.

I actually didn't want to create a new pull request. How could I have added my commits to the existing pull request #40082?
