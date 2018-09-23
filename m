From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: apply upstream patches to fix nondeterministic build failures
Date: Sun, 23 Sep 2018 21:43:07 +0000
Message-ID: <47202.c423850175@nixpkgs.nixlore.dev>
In-Reply-To: <47202@nixpkgs.nixlore.dev>
References: <47202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47202#issuecomment-423850175
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andrew-d unfortunately it still fails in the latest Hydra evaluation: https://hydra.nixos.org/build/81833440 . This build os based on master d9f7d27 , which contains your fix. Please have a look.

I _think_ that's a build timeout or something similar - I don't see any particular error message in [the log](https://hydra.nixos.org/log/i0h1gm22svp6a6x5bmvh777pkzfzi5xa-erlang-18.3.4.8.drv) - output just ends without any messages.
