From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] binutils, build-fhs-userenv: make use of ld fallback
Date: Sat, 20 Apr 2019 08:53:49 +0000
Message-ID: <59595.c485072071@nixpkgs.nixlore.dev>
In-Reply-To: <59595@nixpkgs.nixlore.dev>
References: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-485072071
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is exactly what I want! Thanks for linking that thread, very interesting. I was basically experimenting with the `nix-ld.so.cache` option, but the env var does seem cleaner and doesn't require `ldconfig`.
