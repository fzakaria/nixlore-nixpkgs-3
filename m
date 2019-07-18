From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra can't evaluate nixos:trunk-combined
Date: Thu, 18 Jul 2019 12:54:50 +0000
Message-ID: <64929.c512802661@nixpkgs.nixlore.dev>
In-Reply-To: <64929@nixpkgs.nixlore.dev>
References: <64929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64929#issuecomment-512802661
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The server took a while to get provisioned, but we now have access to it.

We asked for it to be provisioned very nearby to the current hydra server, to:

1) make transferring the state faster
2) reduce latency from hydra to the postgres database

We suspect this special request made it take a longer than usual amount of time.
