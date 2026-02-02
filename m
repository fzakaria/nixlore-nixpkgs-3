From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Mon, 02 Feb 2026 18:22:30 +0000
Message-ID: <456491.r3741161718@nixpkgs.nixlore.dev>
In-Reply-To: <456491@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#pullrequestreview-3741161718
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260202182230.ZU6hGM_XkycKR-PfQo_HJXP6QWKqaRuG2opDkkTk50U@z>

Is there an advantage to having a different environment for server and worker?

I suggest putting the package update in a separate PR so it isn't held up by the module.
Also, we usually use `nixos/tests/authentik` for the commit message.
