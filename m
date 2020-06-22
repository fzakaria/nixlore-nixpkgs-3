From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Mon, 22 Jun 2020 12:11:46 +0000
Message-ID: <88940.c647477672@nixpkgs.nixlore.dev>
In-Reply-To: <88940@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#issuecomment-647477672
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those mass updates are typically stuck for 2-3 weeks (no one wants to review them), so probably there is no point to wait.
> Also that PR is against `staging` which merged to `master` every few weeks.

Ok - updated Mojolicious in this PR to 8.55, so it should be ready I hope :-) Does the perlPackages updates look ok?

Result of `nixpkgs-review pr 88940` [1](https://github.com/Mic92/nixpkgs-review)

  42 packages built:
- abcde

- convos

- perl528Packages.IRCUtils

- perl528Packages.JSONValidator

- perl528Packages.LinkEmbedder

- perl528Packages.MojoIOLoopForkCall

- perl528Packages.MojoJWT

- perl528Packages.MojoPg

- perl528Packages.MojoRedis

- perl528Packages.MojoSQLite

- perl528Packages.Mojolicious

- perl528Packages.MojoliciousPluginMail

- perl528Packages.MojoliciousPluginOpenAPI

- perl528Packages.MojoliciousPluginStatus

- perl528Packages.MojoliciousPluginTextExceptions

- perl528Packages.MojoliciousPluginWebpack

- perl528Packages.Mojomysql

- perl528Packages.MusicBrainz

- perl528Packages.OpenAPIClient

- perl528Packages.ParseIRC

- perl528Packages.TimePiece

- perl528Packages.UnicodeUTF8

- perl530Packages.IRCUtils

- perl530Packages.JSONValidator

- perl530Packages.LinkEmbedder

- perl530Packages.MojoIOLoopForkCall

- perl530Packages.MojoJWT

- perl530Packages.MojoPg

- perl530Packages.MojoRedis

- perl530Packages.MojoSQLite

- perl530Packages.Mojolicious

- perl530Packages.MojoliciousPluginMail

- perl530Packages.MojoliciousPluginOpenAPI

- perl530Packages.MojoliciousPluginStatus

- perl530Packages.MojoliciousPluginTextExceptions

- perl530Packages.MojoliciousPluginWebpack

- perl530Packages.Mojomysql

- perl530Packages.MusicBrainz

- perl530Packages.OpenAPIClient

- perl530Packages.ParseIRC

- perl530Packages.TimePiece

- perl530Packages.UnicodeUTF8
