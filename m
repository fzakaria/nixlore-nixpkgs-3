From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: discover extension packs at runtime
Date: Tue, 29 Oct 2019 13:31:03 +0000
Message-ID: <71127.c547420392@nixpkgs.nixlore.dev>
In-Reply-To: <71127@nixpkgs.nixlore.dev>
References: <71127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71127#issuecomment-547420392
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel stupid commenting when there are much more knowledgeable people here but I have a question about: 

> we might want to hardcode vboxExtpackDir to some imperative location changed during configuration switch

Isn't the location of guest additions always known (even if guest additions aren't compiled)? The `.drv` derivation itself is something that hydra wouldn't mind making and that's what decides the store location ..., so wouldn't it work to compute what path to hardcode?

I should probably shut up ...
