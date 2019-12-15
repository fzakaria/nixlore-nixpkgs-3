From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sun, 15 Dec 2019 04:30:58 +0000
Message-ID: <36759.c565777079@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-565777079
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must admit, I don't know enough nix to continue with this. Apart from the issues mentioned above.. We built one flutter version. How would you package other versions? And what if those other versions require different patches? Or same patch in a different place?
I've seen other packages ship different versions using callPackage but it all looks like magic to me.
https://nixos.org/nixpkgs/manual/#sec-versioning suggests to add all versions to `all-packages.nix` which doesn't sound right?
And I'm assuming users would have to use nix-shell to use multiple flutter versions in different projects. But again, I haven't used nix shell before so I don't know anything about this use case.
