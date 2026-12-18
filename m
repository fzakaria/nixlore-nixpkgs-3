From: "yarrick" <yarrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iodine: 0.8.0 -> 0.9.1
Date: Fri, 18 Dec 2026 17:50:53 +0000
Message-ID: <598749.c7848765164@nixpkgs.nixlore.dev>
In-Reply-To: <598749@nixpkgs.nixlore.dev>
References: <598749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598749#issuecomment-7848765164
X-GitHub-Login: yarrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218175053.wOgWebbSreRZANIlWGsnYMoTDx-oyRKhjJt9q0wGeZs@z>

This is due to ai_addrconfig used in tests running in network sandbox. Pushed a fix in https://github.com/yarrick/iodine/commit/82c365fb2d2d0c06b46e97796a00b91b818b5cec, will add it as a patch
