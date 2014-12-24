From: "prikhi" <prikhi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add uWSGI application server
Date: Wed, 24 Dec 2014 05:19:18 +0000
Message-ID: <5277.c68027313@nixpkgs.nixlore.dev>
In-Reply-To: <5277@nixpkgs.nixlore.dev>
References: <5277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5277#issuecomment-68027313
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you looked into uwsgi's emperor mode:
http://uwsgi-docs.readthedocs.org/en/latest/Emperor.html

This just requires starting the uwsgi in `--emperor` mode and adding configurations or symlinks to a directory.

Let me know if I can help out in any way.
