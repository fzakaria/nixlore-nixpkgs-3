From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: better support non-anonymous services
Date: Sun, 21 Oct 2018 18:16:01 +0000
Message-ID: <48625.c431691148@nixpkgs.nixlore.dev>
In-Reply-To: <48625@nixpkgs.nixlore.dev>
References: <48625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48625#issuecomment-431691148
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That LGTM, but it seems that making `socksListenAddressFaster` optional would also make sense now as some users might use `client.enable = false` to configure the client via `extraConfig` manually. But that can by done later, when somebody actually needs it, IMHO.
