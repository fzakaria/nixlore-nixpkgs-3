From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Meson aware of include directories and library paths
Date: Mon, 25 May 2020 21:11:15 +0000
Message-ID: <86159.c633717402@nixpkgs.nixlore.dev>
In-Reply-To: <86159@nixpkgs.nixlore.dev>
References: <86159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86159#issuecomment-633717402
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not actually sure why we do not use regular `LDFLAGS`

Yes, I have wondered that myself. I suspect it is due to a fear of various make-based build systems overwriting it, but we should probably give it a shot. We do use `PKG_CONFIG_PATH` after all.
