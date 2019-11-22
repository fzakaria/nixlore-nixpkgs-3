From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: unify virtual console options
Date: Fri, 22 Nov 2019 07:27:35 +0000
Message-ID: <71473.c557423118@nixpkgs.nixlore.dev>
In-Reply-To: <71473@nixpkgs.nixlore.dev>
References: <71473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71473#issuecomment-557423118
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I [rebased your PR](https://github.com/pstch/nixpkgs/tree/feature/unified-console-options) on recent master, applying the following steps:
 - fixing the XML in the release notes, removing the commit for indentation that doesn't apply anymore
 - removing the changes to the color palette application
 - removing the old definition of `i18n.consoleKeyMap` in `i18n.nix`

I have tested these commits on my machine by rebasing them on 19.09.
