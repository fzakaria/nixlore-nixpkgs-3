From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nox-review wip" fails with "_gdbm.error: Malformed database file header"
Date: Fri, 26 Oct 2018 09:20:39 +0000
Message-ID: <48878.c433344761@nixpkgs.nixlore.dev>
In-Reply-To: <48878@nixpkgs.nixlore.dev>
References: <48878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48878#issuecomment-433344761
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc nox has a cache in /tmp, remove it and everything should work.
