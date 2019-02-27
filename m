From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.writeTextDir doesn't allow slashes
Date: Wed, 27 Feb 2019 21:55:09 +0000
Message-ID: <50347.c468046345@nixpkgs.nixlore.dev>
In-Reply-To: <50347@nixpkgs.nixlore.dev>
References: <50347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50347#issuecomment-468046345
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this.
As a workaround I was told to use ```writeTextFile { name = "something"; text = ''....''; destination = "/foo/bar.txt"; }```
