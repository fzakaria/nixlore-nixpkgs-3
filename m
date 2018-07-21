From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: simplify some dependency cycles
Date: Sat, 21 Jul 2018 21:16:36 +0000
Message-ID: <43627.c406824055@nixpkgs.nixlore.dev>
In-Reply-To: <43627@nixpkgs.nixlore.dev>
References: <43627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43627#issuecomment-406824055
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Unless there is an alternative fix available we can just do ```doCheck ? !stdenv.isDarwin```, correct? That would restore old behavior until we can figure out what is going on.
