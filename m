From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradio: 3.7.11.1 -> 3.7.13.3
Date: Fri, 29 Jun 2018 23:59:29 +0000
Message-ID: <41431.c401501254@nixpkgs.nixlore.dev>
In-Reply-To: <41431@nixpkgs.nixlore.dev>
References: <41431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41431#issuecomment-401501254
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer [It seems the changes I made to the src fetch broke the GR build.](https://hydra.nixos.org/build/76665175/nixlog/1/tail) I'm also seeing the cmake/clang argument list issue again on master. 

I'll open a pr to fix the src but until the cmake -L explosion is fixed, I'll mark it as WIP since it won't build. 

Sorry about that :/
