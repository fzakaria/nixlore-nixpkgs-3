From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS cross-compile support
Date: Mon, 17 Nov 2014 19:58:18 +0000
Message-ID: <4963.c63365512@nixpkgs.nixlore.dev>
In-Reply-To: <4963@nixpkgs.nixlore.dev>
References: <4963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4963#issuecomment-63365512
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, VMs are slower, but I'd rather have a slower build than to spend the rest of my life fixing cross-compilation issues in upstream packages. The VMs would be managed by nix, so it shouldn't really be noticed beyond the slowdown.

(Testing your rpi.nix file now.)
