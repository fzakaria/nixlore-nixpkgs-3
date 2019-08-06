From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: update cargoSha256 hash
Date: Tue, 06 Aug 2019 23:11:11 +0000
Message-ID: <66233.c518876817@nixpkgs.nixlore.dev>
In-Reply-To: <66233@nixpkgs.nixlore.dev>
References: <66233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66233#issuecomment-518876817
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on a Raspberry Pi or any other AArch64? I experienced the same problem on my Raspberry Pi 3, but not on my x86_64 machine. I do not think the solution is to change the hash, because then the package will be broken on x86_64 machines. I have meant to investigate it further but have not had the time yet. Hear are some readings I had planned to check out:

- https://discourse.nixos.org/t/does-cargo-tooling-pick-up-wrong-crate-name-or-is-it-just-me/2769

- https://github.com/NixOS/nixpkgs/issues/60668

- https://github.com/NixOS/nixpkgs/pull/62935
