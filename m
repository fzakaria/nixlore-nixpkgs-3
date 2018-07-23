From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.4.2 -> 1.4.3
Date: Mon, 23 Jul 2018 09:51:43 +0000
Message-ID: <43997.c407002972@nixpkgs.nixlore.dev>
In-Reply-To: <43997@nixpkgs.nixlore.dev>
References: <43997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43997#issuecomment-407002972
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error on aarch64 looks temporary. The machine has 96-cores, which probably spawned to many compilation threads w.r.t. memory.
