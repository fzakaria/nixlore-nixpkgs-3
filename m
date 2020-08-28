From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Fri, 28 Aug 2020 03:08:19 +0000
Message-ID: <18530.c682299756@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-682299756
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're making a mistake conflating nixpkgs and cache.nixos.org policy here. Even if we *never* stored `debug` outputs, but still built them, it would be useful to CI that the building still works. I'm OKish doing a mass rebuild for myself to get those outputs, but only if I'm sure that mass rebuild won't be in vain because it isn't tesed and bitrots.
