From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why isn't Intellij community edition build from source?
Date: Mon, 26 Jun 2017 08:32:09 +0000
Message-ID: <26866.c310996427@nixpkgs.nixlore.dev>
In-Reply-To: <26866@nixpkgs.nixlore.dev>
References: <26866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26866#issuecomment-310996427
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably because nobody made the effort to build it from source. Archlinux seems to have taken the same route: https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/intellij-idea-community-edition

It look like it requires intellij to build intellij, which would make bootstrapping challenging.
