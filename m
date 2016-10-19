From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet: 0.11.5 -> 0.11.8
Date: Wed, 19 Oct 2016 17:23:17 +0000
Message-ID: <19686.c254881779@nixpkgs.nixlore.dev>
In-Reply-To: <19686@nixpkgs.nixlore.dev>
References: <19686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19686#issuecomment-254881779
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also for backporting it to NixOS 16.09, because it shouldn't break systems and provide useful bugfixes.

Regarding `0.12` and `0.13`: To be honest, I don't know. All I see is that `0.11` is constantly receiving bugfixes. I must be some kind of LTS release. Maybe the stable version of **coreos** is using the `0.11.x` release?

I'm only using `fleetctl` on my machine and not the `fleetd` daemon. So I can't really test the latter one. For that reason I think it would be saver to switch to the latest patch release instead of increasing a `0.x` minor release, which must not be backward compatible (semantic versioning)

Edit:
The stable version of **coreos** uses `0.11.7`. Even the beta and alpha releases still use `0.11.x`: https://coreos.com/releases/#1122.2.0

Edit2:
…oh and fleet is developed by the coreos guys
