From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-blackbox-exporter: coercing cfg to path
Date: Thu, 17 Oct 2019 14:13:13 +0000
Message-ID: <71243.c543194229@nixpkgs.nixlore.dev>
In-Reply-To: <71243@nixpkgs.nixlore.dev>
References: <71243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71243#issuecomment-543194229
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WilliButz: Agreed on the silently adding, this was the main reason why I was not a fan. 

Regarding config out of store and reloading - I dont think this necessarily needs to be solved, I just thought that it was a bit incosnsitent behaviour between the two ways passing the config there.

I agree with the suggestions as improvement over the current state. It might be possibly more ideal to be able to define the whole config in nix itself, but I'm not sure if it's worth the effort and it would also still come with the usual issue of secrets management.

I'll update this PR a bit later.
