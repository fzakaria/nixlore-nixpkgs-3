From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua: moving some package to the luarocks whitelist
Date: Thu, 07 Feb 2019 03:00:13 +0000
Message-ID: <55305.c461271857@nixpkgs.nixlore.dev>
In-Reply-To: <55305@nixpkgs.nixlore.dev>
References: <55305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55305#issuecomment-461271857
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the darwin failure, the chmod is done by luarocks so I wonder what's wrong, maybe it gets a wrong shell  `sh: sw_vers: command not found`.
Is the build flaky https://hydra.nixos.org/job/nixpkgs/gcc8/luaPackages.lgi.x86_64-darwin ?
