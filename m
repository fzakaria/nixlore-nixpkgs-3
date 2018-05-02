From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchs3: allow to name the derivation output
Date: Wed, 02 May 2018 12:31:31 +0000
Message-ID: <39823.c385961700@nixpkgs.nixlore.dev>
In-Reply-To: <39823@nixpkgs.nixlore.dev>
References: <39823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39823#issuecomment-385961700
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last thing though: in my use case, I don't have a multi-user store so I don't care about the .drvs containing my credentials (and as I said, they're temporary, so it doesn't even matter), but some might find it unexpected that their credentials are in the .drv. Some might prefer `impureEnvVars` for that reason. Do any of you care or shall we just put this in like this for now?
