From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add hyperdex.
Date: Mon, 15 Dec 2014 10:29:59 +0000
Message-ID: <5320.c66975211@nixpkgs.nixlore.dev>
In-Reply-To: <5320@nixpkgs.nixlore.dev>
References: <5320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5320#issuecomment-66975211
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pulled each dependency out into its own file, and made autoconf-archive a top-level package because it could be useful for other packages.

I really want a nixfmt (like gofmt) to format my packages for me!
