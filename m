From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use own yarn2nix
Date: Sun, 31 Mar 2019 17:55:27 +0000
Message-ID: <58597.c478363279@nixpkgs.nixlore.dev>
In-Reply-To: <58597@nixpkgs.nixlore.dev>
References: <58597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58597#issuecomment-478363279
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch wrote:
> […] I could think about upstreaming my library to nixpkgs & make it beta. Next problem: I use `hnix` which is regularly broken sadly :(

If that's not possible, I think it would be very nice to have at least a common `yarn2nix/nix-lib` somewhere in `nixpkgs`. This would help a lot on its own.
