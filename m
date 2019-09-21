From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: switch default 9.6 -> 11
Date: Sat, 21 Sep 2019 12:47:35 +0000
Message-ID: <69194.c533795477@nixpkgs.nixlore.dev>
In-Reply-To: <69194@nixpkgs.nixlore.dev>
References: <69194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69194#issuecomment-533795477
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm. On a second thought, there are other services which use PG, which have to be tested:
- mattermost
- miniflux
- restya-board
- bacula
- openfire
- meguca
- matrix-synapse
- hydra
