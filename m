From: "jmininger" <jmininger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellFor with callCabal2nix puts all the package's src into the store instead of just package.yaml
Date: Tue, 09 Jun 2020 19:28:18 +0000
Message-ID: <86775.c641523493@nixpkgs.nixlore.dev>
In-Reply-To: <86775@nixpkgs.nixlore.dev>
References: <86775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86775#issuecomment-641523493
X-GitHub-Login: jmininger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But callCabal2nix requires the src, which means that the src has to get checked in to the nix-store, no?
