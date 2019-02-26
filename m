From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Tue, 26 Feb 2019 13:18:54 +0000
Message-ID: <56273.c467434299@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-467434299
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks wrong:

https://github.com/chunying/gaminganywhere/blob/a8e1e2f1904ac0244033e1acb1c98afbb654c16e/ga/module/server-live555/Makefile#L4

Try adding `CXXFLAGS = "-I${live555}/include/path/to/the/header";` to the package expression.
