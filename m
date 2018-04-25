From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pytaglib: init at 1.4.3
Date: Wed, 25 Apr 2018 21:46:34 +0000
Message-ID: <39498.c384444718@nixpkgs.nixlore.dev>
In-Reply-To: <39498@nixpkgs.nixlore.dev>
References: <39498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39498#issuecomment-384444718
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix sandboxes are not enabled by default because they slow down some operations. It is not so significant, which is why many people have some just enabled by default by having `nix.useSandbox = true;` in configuration.nix.
