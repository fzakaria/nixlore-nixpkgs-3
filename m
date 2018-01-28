From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass: Change from mono40 to mono50
Date: Sun, 28 Jan 2018 23:20:28 +0000
Message-ID: <34358.c361105868@nixpkgs.nixlore.dev>
In-Reply-To: <34358@nixpkgs.nixlore.dev>
References: <34358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34358#issuecomment-361105868
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason why we shouldn't compile with with `mono54` right away? Builds for me.

The other question is why is `mono40` the default anyway. No support for newer TLS versions is a security issue.

cc @orivej @copumpkin because they have done mono stuff in the last few weeks.
