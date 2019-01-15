From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Python library wrappers
Date: Tue, 15 Jan 2019 16:49:05 +0000
Message-ID: <53816.c454463948@nixpkgs.nixlore.dev>
In-Reply-To: <53816@nixpkgs.nixlore.dev>
References: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816#issuecomment-454463948
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the point about executables. Why wouldn't `exec` work there? Seems much more flexible to me in either case.

We could just use `writeTextFile` to store the file to exec in the nix store.
