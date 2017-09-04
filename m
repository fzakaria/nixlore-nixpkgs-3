From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make listen addresses configurable
Date: Mon, 04 Sep 2017 12:21:59 +0000
Message-ID: <27403.c326949660@nixpkgs.nixlore.dev>
In-Reply-To: <27403@nixpkgs.nixlore.dev>
References: <27403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27403#issuecomment-326949660
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Killing `virtualHosts.port` in favor of `virtualHost.listen` deserves a release-note entry and possible a renamedOption entry as it breaks module compatibility with 17.03
