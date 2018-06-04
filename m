From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems building python36Packages.cython on aarch64 on latest nixos-unstable
Date: Mon, 04 Jun 2018 11:51:35 +0000
Message-ID: <41347.c394328148@nixpkgs.nixlore.dev>
In-Reply-To: <41347@nixpkgs.nixlore.dev>
References: <41347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41347#issuecomment-394328148
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if upstream want's to fix this and I believe that it's "always" been an issue. Thinking if we maybe could disable the tests depending on architecture just to have binary cached packages working...
