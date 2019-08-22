From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.5.2 -> 2.5.3
Date: Thu, 22 Aug 2019 23:26:58 +0000
Message-ID: <67306.c524115370@nixpkgs.nixlore.dev>
In-Reply-To: <67306@nixpkgs.nixlore.dev>
References: <67306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67306#issuecomment-524115370
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It ought to be fixed with `--define-variable datadir ${CMAKE_INSTALL_DATADIR}`, see https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/. Not sure what the equivalent thing is for CMake.
