From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.0.3 -> 1.0.5
Date: Mon, 02 Mar 2020 18:39:06 +0000
Message-ID: <81536.c593552637@nixpkgs.nixlore.dev>
In-Reply-To: <81536@nixpkgs.nixlore.dev>
References: <81536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81536#issuecomment-593552637
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know :). aria2p imports "poetry", so it needs to consume as a package. the `format = "pyproject";` will use the executable from pkgs
