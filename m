From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: run make install in parallel
Date: Sun, 15 Dec 2019 20:12:05 +0000
Message-ID: <75696.c565842436@nixpkgs.nixlore.dev>
In-Reply-To: <75696@nixpkgs.nixlore.dev>
References: <75696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75696#issuecomment-565842436
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this actually go to `staging`? For ordinary individual kernel bumps I'm normally fine with going directly to `master`, but this is every kernel package + every dependency...

Note this isn't a hard rejection; just a thought.
