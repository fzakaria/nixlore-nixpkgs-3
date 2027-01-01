From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matterjs-server: add matterPort and matterInterfaces options
Date: Fri, 01 Jan 2027 16:09:43 +0000
Message-ID: <609449.r6584484119@nixpkgs.nixlore.dev>
In-Reply-To: <609449@nixpkgs.nixlore.dev>
References: <609449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609449#pullrequestreview-6584484119
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't like relying on this seemingly undocumented option for running with a fixed port while upstream actively discourages doing this.

I would prefer recommending increased conntrack timeouts and linking to upstreams requirements file (and maybe provide a nix snippet for these).
