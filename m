From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: hydra build failed
Date: Tue, 27 Aug 2019 22:20:36 +0000
Message-ID: <66120.c525505640@nixpkgs.nixlore.dev>
In-Reply-To: <66120@nixpkgs.nixlore.dev>
References: <66120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66120#issuecomment-525505640
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc and its dependencies fail to build again on `x86_64`, because of an error propagating from `nix-2.2.2-x86_64-unknown-linux-musl` https://hydra.nixos.org/build/99352647

Why can't cache.nixos.org keep the latest working version, anyway? I am not going to build firefox!
