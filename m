From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afl-qemu: update to qemu 2.10.0, as specified by afl 2.52b
Date: Sat, 22 Dec 2018 21:15:06 +0000
Message-ID: <51398.c449598032@nixpkgs.nixlore.dev>
In-Reply-To: <51398@nixpkgs.nixlore.dev>
References: <51398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51398#issuecomment-449598032
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok this appears to do the right thing - not convinced it actually ends up with a clearer result and it requires the odd fixed-point-y thing in afl's `default.nix`, but whatever.

At some point I should probably also look at enabling it for more platforms - I think its x86 restriction is just there out of conservativeness.
