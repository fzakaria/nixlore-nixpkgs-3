From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update spotify to 0.9.0.133
Date: Fri, 03 May 2013 09:20:16 +0000
Message-ID: <498.c17385448@nixpkgs.nixlore.dev>
In-Reply-To: <498@nixpkgs.nixlore.dev>
References: <498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498#issuecomment-17385448
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why just some packages? I thought hydra already mirrored sources, but it doesn't? Wouldn't it be really nice if sources were also available from the binary-cache or hydra or something. fetchurl could try hydra after failing to use any other mirror. Or maybe fetchurl should try hydra mirror _first_?

Buildroot (an embedded build system) autobuilders caches sources so that if upstream disappears it will not break the build. I'd like to see that in nix too.
