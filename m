From: "ivan-m" <ivan-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gnustep-make on osx 10.12
Date: Tue, 15 Aug 2017 01:28:46 +0000
Message-ID: <27946.c322352941@nixpkgs.nixlore.dev>
In-Reply-To: <27946@nixpkgs.nixlore.dev>
References: <27946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27946#issuecomment-322352941
X-GitHub-Login: ivan-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjhoy the [nixpkgs-unstable channel](https://github.com/NixOS/nixpkgs-channels/commits/nixpkgs-unstable) doesn't seem to have been updated for 9 days now, and the solution in bf8c125 [doesn't seem to be there](https://github.com/NixOS/nixpkgs-channels/blob/nixpkgs-unstable/pkgs/build-support/cc-wrapper/default.nix#L181) (and also isn't there if I view that file in the channel unpacked locally).
