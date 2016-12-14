From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packagekit: add 'enableNixBackend' as an option
Date: Wed, 14 Dec 2016 21:45:40 +0000
Message-ID: <21157.c267166477@nixpkgs.nixlore.dev>
In-Reply-To: <21157@nixpkgs.nixlore.dev>
References: <21157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21157#issuecomment-267166477
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok this could be done by passing a `--disable-nix` configureFlag to the packagekit build. It wouldn't make much sense though, to have the nix build of packagekit not support the nix backend ;-)

@matthewbauer do you have time to fix packagekit for the newest nix and put those patches into our build until they have been released into packagekit itself?
