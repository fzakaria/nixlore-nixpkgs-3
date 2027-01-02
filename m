From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustpbx: init at 0.5.2
Date: Sat, 02 Jan 2027 15:33:00 +0000
Message-ID: <599123.c8310269257@nixpkgs.nixlore.dev>
In-Reply-To: <599123@nixpkgs.nixlore.dev>
References: <599123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599123#issuecomment-8310269257
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to commit the lockfile?
Can you look for the syntax of how to define the cargohash?
Commuting 7k+ lines to nixpkgs is a big downside of this.
Otherwise the rest looks good, happy to merge after we reduce the diff
