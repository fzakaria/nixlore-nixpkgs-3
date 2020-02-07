From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Fri, 07 Feb 2020 10:55:53 +0000
Message-ID: <79171.c583339793@nixpkgs.nixlore.dev>
In-Reply-To: <79171@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#issuecomment-583339793
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the time being, `gettext` is turned into an alias to
> `gettext-runtime` to ease transition.

Looking at the [tree](https://github.com/NixOS/nixpkgs/pull/79171#discussion_r376330730), `gettext` should probably be alias of `gettext-tools` since things depending on it usually just need `msgfmt`.
