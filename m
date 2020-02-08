From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm.pools.<name>.phpEnv` values are not quoted
Date: Sat, 08 Feb 2020 12:38:10 +0000
Message-ID: <79469.c583732893@nixpkgs.nixlore.dev>
In-Reply-To: <79469@nixpkgs.nixlore.dev>
References: <79469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79469#issuecomment-583732893
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be more intuitive if `phpEnv.myval` accepted strings or booleans. `phpEnv.myval = true;` would not be quoted in the generated configuration, but all string values would be.
