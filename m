From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Fri, 06 Mar 2020 16:19:00 +0000
Message-ID: <79975.c595843687@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-595843687
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would probably also make sense to remove the comment in ```pkgs/build-support/rust/default.nix``` about this issue, as it is not only incorrect now but also refers to none existing documents.
