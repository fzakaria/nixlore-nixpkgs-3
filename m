From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua: moving some package to the luarocks whitelist
Date: Tue, 12 Feb 2019 08:05:52 +0000
Message-ID: <55305.c462657278@nixpkgs.nixlore.dev>
In-Reply-To: <55305@nixpkgs.nixlore.dev>
References: <55305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55305#issuecomment-462657278
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked on nixos-dev for the machine to be fixed so hopefully there should be no space problem anymore. if darwin passes, I may move unzip to nativeBuildInputs. Is it going to be propagated ? in case someone wants to run `luarocks unpack <src.rock>` (is nativePropagatedBuildInputs a thing  ?)
