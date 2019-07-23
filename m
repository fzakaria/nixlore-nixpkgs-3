From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: the future of npm tooling in nixpkgs (yarn2nix)
Date: Tue, 23 Jul 2019 09:20:41 +0000
Message-ID: <65274.c514127856@nixpkgs.nixlore.dev>
In-Reply-To: <65274@nixpkgs.nixlore.dev>
References: <65274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65274#issuecomment-514127856
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach which is interesting is @nmattia's https://github.com/nmattia/napalm which doesn't try to place files on disk but instead spawns a fake NPM registry. It only works for NPM but I assume that it could be adapted for yarn as well. The advantage is that it requires much less nix code and we don't have to depend on undocumented disk locations.
