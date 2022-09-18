From: "baracunatana" <baracunatana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Sun, 18 Sep 2022 19:42:22 +0000
Message-ID: <9656.c1250373982@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-1250373982
X-GitHub-Login: baracunatana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also incluide `programs.slock.enable = true;` in your `configuration.nix` and that should take care of everyting.
`
