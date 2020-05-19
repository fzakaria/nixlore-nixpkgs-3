From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.elpi: 1.10.2 -> 1.11.0
Date: Tue, 19 May 2020 01:41:01 +0000
Message-ID: <87711.c630524725@nixpkgs.nixlore.dev>
In-Reply-To: <87711@nixpkgs.nixlore.dev>
References: <87711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87711#issuecomment-630524725
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no need for the complexity of several versions of OMP and ppxfind.

Good to know, I did not know how to check whether a change like #88087 broke stuff, so I worked-around. I will update this PR as soon as #88087 is merged. But anyway I am still waiting for coq-elpi's next release before changing this pr to "ready".
