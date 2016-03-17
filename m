From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git: fails with rev containing "/"
Date: Thu, 17 Mar 2016 18:36:53 +0000
Message-ID: <13921.c198024937@nixpkgs.nixlore.dev>
In-Reply-To: <13921@nixpkgs.nixlore.dev>
References: <13921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13921#issuecomment-198024937
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at git blame, I think @nbp wrote this function. Probably some change elsewhere made it broken.
