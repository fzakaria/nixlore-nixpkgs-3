From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: init at unstable-2019-05-07
Date: Tue, 13 Jun 2017 01:39:37 +0000
Message-ID: <26537.c307981629@nixpkgs.nixlore.dev>
In-Reply-To: <26537@nixpkgs.nixlore.dev>
References: <26537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26537#issuecomment-307981629
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My commit was just merged, so I switched to their repo. It's using fetchFromGithub now as well. I still can't build off a stable release because both previous stable releases (3.1.0 and 3.1.0) fail to compile on gcc because of conflicting function definitions (already fixed in upstream).
