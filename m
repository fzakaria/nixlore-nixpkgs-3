From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme timeout because services.nginx takes time to start
Date: Thu, 05 Mar 2020 20:09:27 +0000
Message-ID: <81842.c595423482@nixpkgs.nixlore.dev>
In-Reply-To: <81842@nixpkgs.nixlore.dev>
References: <81842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81842#issuecomment-595423482
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Should adding to `after` what is already added to [`wants`](https://github.com/NixOS/nixpkgs/blob/2467f13f7ba0cee19557e1fe3a3e76fb76078637/nixos/modules/services/web-servers/nginx/default.nix#L682) fix the issue?
