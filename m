From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Undervolt: Make timer optional
Date: Tue, 12 May 2020 22:42:44 +0000
Message-ID: <86632.c627638160@nixpkgs.nixlore.dev>
In-Reply-To: <86632@nixpkgs.nixlore.dev>
References: <86632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86632#issuecomment-627638160
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry, I missed the notification. 
In the root of nixpkgs you can run `nix-build nixos/release.nix -A manual.x86_64-linux` this outputs a path to the nix-store. In the generated path you will find the html at `/share/doc/nixos/index.html`
