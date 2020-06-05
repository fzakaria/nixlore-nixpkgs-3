From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Fri, 05 Jun 2020 15:18:34 +0000
Message-ID: <75164.r425384917@nixpkgs.nixlore.dev>
In-Reply-To: <75164@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#pullrequestreview-425384917
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I commented a long time ago that it LGTM. I'm not sure what this PR does that an overlay couldn't do? Overlays would be needed anyway for someone to use `devMode`... I object just a bit to adding extra flags that are not packages while I think most of them can be binded to `doCheck` instead? I think that although tests are disabled, we should support them _almost_, so here's my opinion.
