From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Tue, 10 Mar 2020 19:24:39 +0000
Message-ID: <81940.c597269212@nixpkgs.nixlore.dev>
In-Reply-To: <81940@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#issuecomment-597269212
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Infinisil I just realized I missed something here... any thoughts on how to deal with this? https://dev.mysql.com/doc/refman/8.0/en/option-files.html#option-file-inclusions

I realized that `include` directives really work against the new declarative/merging nature of a `settings` option, so I resolved this outstanding issue by including a `configFile` escape hatch.

Does anyone have any other requests before merging this?
