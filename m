From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Thu, 17 Nov 2016 13:32:53 +0000
Message-ID: <20471.c261247096@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-261247096
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz maybe we could still `cp` the closure and then use nixos-install? Assuming that nixos-install substituter is the slow part.
