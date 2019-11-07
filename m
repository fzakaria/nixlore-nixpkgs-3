From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zola 0.9.0 doesn't build on darwin
Date: Thu, 07 Nov 2019 21:10:12 +0000
Message-ID: <72972.c551265463@nixpkgs.nixlore.dev>
In-Reply-To: <72972@nixpkgs.nixlore.dev>
References: <72972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72972#issuecomment-551265463
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only idea I've come up with, at this point, is to fork https://github.com/compass-rs/sass-rs and remove the "sass-sys/libsass" directory.
