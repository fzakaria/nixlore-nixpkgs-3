From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to "determined the impact on package closure size"
Date: Sat, 05 Feb 2022 17:59:23 +0000
Message-ID: <51368.c1030670256@nixpkgs.nixlore.dev>
In-Reply-To: <51368@nixpkgs.nixlore.dev>
References: <51368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51368#issuecomment-1030670256
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I never know for sure what to use between `nix path-info -s` (lowercase), `nix path-info -S` (uppercase) and `nix-store -q --size`.

Plus how to get human-readable numbers because without `-h` nix path-info outputs raw numbers that you _assume_ to be bytes but it's not clear in the output.
