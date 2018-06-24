From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: provide multiple src url mirrors
Date: Sun, 24 Jun 2018 19:06:11 +0000
Message-ID: <41871.c399779673@nixpkgs.nixlore.dev>
In-Reply-To: <41871@nixpkgs.nixlore.dev>
References: <41871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41871#issuecomment-399779673
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I left the mariadb.com and mariadb.org mirrors, but for connector-c I've swapped it to rely on just [one HTTPS mirror from the list of official mirrors](https://downloads.mariadb.org/connector-c/2.3.6/).  Also rebased to fix merge conflicts with a connector-c update.
