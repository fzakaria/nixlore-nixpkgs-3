From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add valgrind support
Date: Tue, 06 Jun 2017 18:11:19 +0000
Message-ID: <26418.c306571115@nixpkgs.nixlore.dev>
In-Reply-To: <26418@nixpkgs.nixlore.dev>
References: <26418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26418#issuecomment-306571115
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, my understanding is that there's a macro call defined in valgrind headers that is used to insert specific code patterns into the resulting binaries.  Those are then recognized when interpreted by valgrind.

It's only a build time dependency a `valgrind-light` is pretty light.
