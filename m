From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel hasn't updated in over a month
Date: Tue, 31 Mar 2015 08:24:52 +0000
Message-ID: <7083.c87993108@nixpkgs.nixlore.dev>
In-Reply-To: <7083@nixpkgs.nixlore.dev>
References: <7083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7083#issuecomment-87993108
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last bit missing is the cups test: http://hydra.nixos.org/build/20935181/log/raw

Cups systemd service was recently renamed, so maybe that's the reason for failure
