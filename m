From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: init at 0.0.11
Date: Sun, 24 May 2020 21:56:39 +0000
Message-ID: <85898.c633306607@nixpkgs.nixlore.dev>
In-Reply-To: <85898@nixpkgs.nixlore.dev>
References: <85898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85898#issuecomment-633306607
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see you commented at https://github.com/ryantm/nixpkgs-update/issues/203, I think it'll work out for you if you'd not only rename the variable `modSha256` to `vendorSha256`, but also zero it out before you rerun `nix-build`.
