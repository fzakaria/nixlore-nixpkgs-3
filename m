From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] override newaliases and mailq with symlinks
Date: Sun, 28 Feb 2016 06:56:01 +0000
Message-ID: <12033.c189803821@nixpkgs.nixlore.dev>
In-Reply-To: <12033@nixpkgs.nixlore.dev>
References: <12033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12033#issuecomment-189803821
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking about reviving this, now that the problem seems to come from Postfix instead of Nixpkgs. Debian/Ubuntu does the same thing http://anonscm.debian.org/cgit/users/lamont/postfix.git/tree/debian/rules#n123.
