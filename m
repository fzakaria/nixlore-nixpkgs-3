From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: hydra build failed
Date: Mon, 05 Aug 2019 22:55:05 +0000
Message-ID: <66120.c518431277@nixpkgs.nixlore.dev>
In-Reply-To: <66120@nixpkgs.nixlore.dev>
References: <66120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66120#issuecomment-518431277
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this means that anything that depends on rustc to build is not built by hydra and thus is also currently not served on cache.nixos.org, right?
