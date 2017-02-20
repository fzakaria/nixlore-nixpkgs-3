From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ocaml-cow & update needed ocaml-packages (especially async_ssl related stuff)
Date: Mon, 20 Feb 2017 22:02:49 +0000
Message-ID: <22967.c281192497@nixpkgs.nixlore.dev>
In-Reply-To: <22967@nixpkgs.nixlore.dev>
References: <22967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22967#issuecomment-281192497
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this kind of reasoning is flowed. In the long term, every single package that is currently in nixpkgs will be removed or completely rewritten. Each package is a temporary hack to accommodate for the current state of the world. We cannot just wait that everything eventually gets fixed.

`trv` in nixpkgs is available on 4.02 only. It builds and seems to work. It has been recently added with — I guess — some user need in mind. And I don’t see how removing it will help solving actual issues (like, say, having `ocamlPackages_latest.sexplib` build).
