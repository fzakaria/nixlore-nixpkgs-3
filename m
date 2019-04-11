From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add python as a runtime dependency for tracker search
Date: Thu, 11 Apr 2019 18:15:45 +0000
Message-ID: <59293.c482238573@nixpkgs.nixlore.dev>
In-Reply-To: <59293@nixpkgs.nixlore.dev>
References: <59293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59293#issuecomment-482238573
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could call for the maintainer, if we do the patching.

Do you mean I should add myself as a maintainer? If you want to avoid patching upstream code we could use [wrapProgram](https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions) instead. It would wrap qbittorrent with a shell script, but it would probably be easier to maintain.

There is a similar discussion in https://github.com/NixOS/nixpkgs/pull/57590.
