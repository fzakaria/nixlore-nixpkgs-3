From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Tue, 10 Mar 2020 20:21:33 +0000
Message-ID: <81940.r372292365@nixpkgs.nixlore.dev>
In-Reply-To: <81940@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#pullrequestreview-372292365
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With a fully declarative NixOS config these `!include` statements can even be replaced with a separate NixOS module that gets `imports`ed, because the new `settings` option now handles composition :). So it's not entirely unjustified to not support it (though this doesn't work with includes from runtime paths). How it's done now looks good

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
