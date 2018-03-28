From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commandergenius: 1822release -> 2.2.0
Date: Wed, 28 Mar 2018 07:39:00 +0000
Message-ID: <37929.c376791493@nixpkgs.nixlore.dev>
In-Reply-To: <37929@nixpkgs.nixlore.dev>
References: <37929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37929#issuecomment-376791493
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz oh crap sorry, I rebased the wrong change. Setting the flags in `preConfigure` provides a proper structure as `$out` will be evaluated properly :-D
