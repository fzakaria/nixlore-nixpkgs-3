From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add discourse package & nixos module
Date: Sat, 27 Jul 2019 20:09:28 +0000
Message-ID: <59981.c515710222@nixpkgs.nixlore.dev>
In-Reply-To: <59981@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981#issuecomment-515710222
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the sha256 would change for every architecture because the tool doesn't download the same dependency set

I guess it could be `v8DependencyFor = { x86_64-linux = ...; aarch64-linux = ...; }`, no? I think the main issue would be producing the updated hashes for each platforms on update though. Anything I'm missing?
