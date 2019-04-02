From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use own yarn2nix
Date: Tue, 02 Apr 2019 09:34:08 +0000
Message-ID: <58597.c478919514@nixpkgs.nixlore.dev>
In-Reply-To: <58597@nixpkgs.nixlore.dev>
References: <58597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58597#issuecomment-478919514
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `yarn2nix/nix-lib` somewhere in `nixpkgs`

At least for my implementation, the library is bound to the version of the tool (because changes normally propagate though to the library). Bear in mind that `nomeata/yarn2nix` and `Profpatsch/yarn2nix` only share their name, but are not compatible in any way.
