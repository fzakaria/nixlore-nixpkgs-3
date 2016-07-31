From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qt57: add darwin support + add new modules
Date: Sun, 31 Jul 2016 18:10:33 +0000
Message-ID: <17328.c236446794@nixpkgs.nixlore.dev>
In-Reply-To: <17328@nixpkgs.nixlore.dev>
References: <17328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17328#issuecomment-236446794
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the difference between buildInputs and nativeBuildInputs when you're not cross-compiling?

None, except documenting which inputs may be retained as runtime dependencies. I don't know if it will cross-compile, but I inherited the package that way.
