From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: configurable system-wide malloc
Date: Wed, 29 May 2019 16:56:37 +0000
Message-ID: <60187.c497021378@nixpkgs.nixlore.dev>
In-Reply-To: <60187@nixpkgs.nixlore.dev>
References: <60187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60187#issuecomment-497021378
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(If you're looking for another potential hardened allocator, Scudo has seen some good amounts of battle-testing. I suspect it might have less side effects.)
