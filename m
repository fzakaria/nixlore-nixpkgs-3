From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Wed, 11 Nov 2020 21:16:15 +0000
Message-ID: <87909.c725665709@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-725665709
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux hello builds (and runs) successfully as well. I'd be happy to watch Hydra as well, though I'm a little confused about how all that works; there seems to be a hydra job for staging at https://hydra.nixos.org/jobset/nixpkgs/staging, but it looks like it only gets run every few months?
