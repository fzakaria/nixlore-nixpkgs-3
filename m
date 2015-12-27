From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix a fetchgit problem
Date: Sun, 27 Dec 2015 11:09:51 +0000
Message-ID: <11975.c167401617@nixpkgs.nixlore.dev>
In-Reply-To: <11975@nixpkgs.nixlore.dev>
References: <11975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11975#issuecomment-167401617
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that's intentional, it removes everything git-related (also .gitattributes). Just set `leaveDotGit = true` if you need them.
