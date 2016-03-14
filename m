From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix ntfy
Date: Mon, 14 Mar 2016 15:31:28 +0000
Message-ID: <13894.c196369436@nixpkgs.nixlore.dev>
In-Reply-To: <13894@nixpkgs.nixlore.dev>
References: <13894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13894#issuecomment-196369436
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this the same as `nix-build --option build-use-sandbox true`? I tried it and I don't get any errors.

Only if you don't have the nix daemon running. So it won't work on NixOS where you have to use nix.useChroot
