From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is not very nix-ish
Date: Sat, 21 Nov 2015 22:19:01 +0000
Message-ID: <11144.c158686413@nixpkgs.nixlore.dev>
In-Reply-To: <11144@nixpkgs.nixlore.dev>
References: <11144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11144#issuecomment-158686413
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And regarding the 4th point, as @wizeman notes:

> If I understand correctly your 4th point, I think it may also not be easy to accomplish at this point in time (but I hope I'm wrong). As far as I know, there is no way to tell cargo how to use an already-built library. I think I asked the Cargo developers how to do this, and IIRC they told me this is not supported because Rust doesn't have a stable ABI yet (which is probably a poor excuse in Nix's case).

 That's precisely what I recall from the last time I looked into Rust on Nix.
