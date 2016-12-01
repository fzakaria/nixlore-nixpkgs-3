From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntp-4.2.8p9 fails to build against libressl
Date: Thu, 01 Dec 2016 23:22:20 +0000
Message-ID: <20843.c264326619@nixpkgs.nixlore.dev>
In-Reply-To: <20843@nixpkgs.nixlore.dev>
References: <20843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20843#issuecomment-264326619
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a substitute for ntp in cache (https://hydra.nixos.org/build/44311688); the fact that nixos-rebuild wants to build the package indicates that something's not quite right.
