From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to Hydra module
Date: Wed, 03 Aug 2016 07:17:14 +0000
Message-ID: <17469.c237161547@nixpkgs.nixlore.dev>
In-Reply-To: <17469@nixpkgs.nixlore.dev>
References: <17469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17469#issuecomment-237161547
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why do we have to change the default comparing to upstream Hydra? https://github.com/NixOS/hydra/blob/master/hydra-module.nix#L168

Pinning of uids will be unnecessary once https://github.com/NixOS/nixpkgs/issues/14148 is fixed, but let's do this for now.
