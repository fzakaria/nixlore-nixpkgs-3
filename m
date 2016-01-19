From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 15:24:33 +0000
Message-ID: <12474.c172887290@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172887290
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just don't understand how it requires coreutils env to allow this, or why it is positive to expose the extra API surface that the GNU version provides.

There is no NixOS system in the world that doesn't have `coreutils` installed anyway, so using a special variant of `env` just _adds_ complexity instead of reducing it.
