From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Exponentially reduce computation time needed for replace-dependency by u...
Date: Mon, 29 Sep 2014 00:27:45 +0000
Message-ID: <4313.c57106153@nixpkgs.nixlore.dev>
In-Reply-To: <4313@nixpkgs.nixlore.dev>
References: <4313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4313#issuecomment-57106153
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roconnor I just tested this using replaceDependency on bash and it reduced my evaluation time from 65 minutes to almost instantaneously! Thanks!

Assuming it does the same thing as the old one, +1 for merging it.
