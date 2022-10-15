From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remove carnix from the nixpkgs manual
Date: Sat, 15 Oct 2022 01:42:17 +0000
Message-ID: <57235.c1279627812@nixpkgs.nixlore.dev>
In-Reply-To: <57235@nixpkgs.nixlore.dev>
References: <57235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57235#issuecomment-1279627812
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on a pr to remove carnix completely, but I'm not sure who should be the replacement

Some possible candidates I found:
- [crate2nix](https://github.com/kolloch/crate2nix) - this is the one I'm leaning towards, already packaged in nixpkgs and seems to integrate with buildRustCrate
- [cargo2nix](https://github.com/cargo2nix/cargo2nix) - looks similar to crate2nix, not sure how they compare
- [naersk](https://github.com/nix-community/naersk) - no code generation, seems to be very popular
- [crane](https://github.com/ipetkov/crane) - looks similar to naersk, seems to have grown in popularity recently
