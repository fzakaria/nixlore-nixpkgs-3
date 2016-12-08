From: "pingberlin" <pingberlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.gitlab doesn't install with grsecurity enabled
Date: Thu, 08 Dec 2016 20:33:08 +0000
Message-ID: <20959.c265847395@nixpkgs.nixlore.dev>
In-Reply-To: <20959@nixpkgs.nixlore.dev>
References: <20959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20959#issuecomment-265847395
X-GitHub-Login: pingberlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be a good idea to have a vulnerable version of ruby in the nix store as an alternative ruby package for services like gitlab, so users of the gitlab service wouldn't need to recompile everytime due to overriding things in their "configuration.nix"?
