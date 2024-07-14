From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers (i.e. `sudo`) do not work in FHSEnvs
Date: Sun, 14 Jul 2024 18:06:04 +0000
Message-ID: <69338.c2227431181@nixpkgs.nixlore.dev>
In-Reply-To: <69338@nixpkgs.nixlore.dev>
References: <69338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69338#issuecomment-2227431181
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm linking [this other issue on documenting suid wrappers](https://github.com/NixOS/nixpkgs/issues/154128) because it's actually not clear how to proceed when packaging something that needs to access a suid binary, especially when this is inside any kind of jail
