From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitterentropy: make man pages reproducible
Date: Tue, 07 Jan 2020 09:56:10 +0000
Message-ID: <77202.c571516847@nixpkgs.nixlore.dev>
In-Reply-To: <77202@nixpkgs.nixlore.dev>
References: <77202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77202#issuecomment-571516847
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, I didn't know about `fetchpatch`. I'm not sure it will work in this case though - I tried it with `fetchurl` at first, but that commit doesn't apply cleanly to 2.2.0
