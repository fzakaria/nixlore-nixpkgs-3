From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build Cargo.nix fails
Date: Fri, 25 Oct 2019 21:42:45 +0000
Message-ID: <57379.c546523254@nixpkgs.nixlore.dev>
In-Reply-To: <57379@nixpkgs.nixlore.dev>
References: <57379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57379#issuecomment-546523254
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samhug I am still not yet there. Can you outline shortly what you did to make it working or how to use your overlay to build the crate "the nix way"?
I have generated the Cargo.nix and the crates-io.nix as outlined in the docs.
What now instead of the nix-build call?
(when running nix-build with the default.nix from your overlay repository I get an error but even when changing the default.nix header to standalone I have no luck)
