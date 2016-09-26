From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rethinkdb: 2.3.4 -> 2.3.5
Date: Mon, 26 Sep 2016 12:40:48 +0000
Message-ID: <18155.c249558364@nixpkgs.nixlore.dev>
In-Reply-To: <18155@nixpkgs.nixlore.dev>
References: <18155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18155#issuecomment-249558364
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rushmorem This is much more than a simple version bump, you are adding a Python dependency.

Why are you wrapping the start script with the Python package? It would be good if that bit got reverted.
