From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add astropy to nixpkgs.
Date: Wed, 07 Jun 2017 16:13:17 +0000
Message-ID: <26444.c306845250@nixpkgs.nixlore.dev>
In-Reply-To: <26444@nixpkgs.nixlore.dev>
References: <26444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26444#issuecomment-306845250
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay it doesn't look like it failed Travis for any legitimate reason apart from all the dependencies being built, with tests. 

As each of the dependencies is massive in of itself I think Travis is choking on the enormous amount of tests for each module.
