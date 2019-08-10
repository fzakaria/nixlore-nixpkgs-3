From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: init at 0.9.6
Date: Sat, 10 Aug 2019 17:02:04 +0000
Message-ID: <65853.c520164673@nixpkgs.nixlore.dev>
In-Reply-To: <65853@nixpkgs.nixlore.dev>
References: <65853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65853#issuecomment-520164673
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wahjava If you're able to fix the `darwin` build issue that is great, but if not please update `platforms` accordingly.

I can try. I think I know what needs to be fixed, need `LD_LIBRARY_PATH` equivalent for for Darwin platform. I will ask in channel, if someone can try it on their Darwin builders.
