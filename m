From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xstatic-jquery-ui: 1.11.0.1 -> 1.12.0.1
Date: Thu, 15 Dec 2016 00:18:21 +0000
Message-ID: <21161.c267198350@nixpkgs.nixlore.dev>
In-Reply-To: <21161@nixpkgs.nixlore.dev>
References: <21161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21161#issuecomment-267198350
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc only bepasty-server depends on xstatic-jquery-ui.
I tested building and executing bepasty-server and the webui worked fine (web console showed no issues). Also, i checked if the correct jquery-ui file gets send by the server.

Not sure if jquery-ui is bundled in other nix packages though ;)
