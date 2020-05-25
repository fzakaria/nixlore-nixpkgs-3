From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Mon, 25 May 2020 13:47:16 +0000
Message-ID: <84146.c633581278@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#issuecomment-633581278
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @peterhoeg! Would you see any value in a `statements` option, or would you encourage users to append to the `service` `postStart` option?
