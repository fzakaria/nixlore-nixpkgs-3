From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7 Full: sqlite3 module doesn't work in virtualenv
Date: Fri, 18 Apr 2014 16:18:40 +0000
Message-ID: <492.c40821247@nixpkgs.nixlore.dev>
In-Reply-To: <492@nixpkgs.nixlore.dev>
References: <492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492#issuecomment-40821247
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll close this since I believe the initial issue is solved.

We could create a new ticket to tackle the issue of virtualenvs surviving garbage collection, but I'm not sure there is a nice way. At any rate, we should document the situation and encourage people to use nix instead of virtualenv where possible and otherwise to recreate their virtualenvs after garbage collection.
