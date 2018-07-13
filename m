From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices: fix symlink created to match version
Date: Fri, 13 Jul 2018 00:16:38 +0000
Message-ID: <43445.c404688629@nixpkgs.nixlore.dev>
In-Reply-To: <43445@nixpkgs.nixlore.dev>
References: <43445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43445#issuecomment-404688629
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builtins.splitVersion seems to be missing on the ofborg builder

Whoops, honestly was surprised to see it myself (nix repl completion woohoo), pushed a fix. Thanks!
