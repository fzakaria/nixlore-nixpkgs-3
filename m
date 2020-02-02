From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dnscrypt-proxy2: init
Date: Sun, 02 Feb 2020 00:09:43 +0000
Message-ID: <78543.c581083182@nixpkgs.nixlore.dev>
In-Reply-To: <78543@nixpkgs.nixlore.dev>
References: <78543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78543#issuecomment-581083182
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also noticed that we had the rename for `services.networking.dnscrypt-proxy` but the module is ` services.dnscrypt-proxy`. Fixed that.
