From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vboxnet0.service failed
Date: Tue, 17 Feb 2015 21:44:55 +0000
Message-ID: <6037.c74760708@nixpkgs.nixlore.dev>
In-Reply-To: <6037@nixpkgs.nixlore.dev>
References: <6037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6037#issuecomment-74760708
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry for keeping you waiting so long, I'm currently moving.
Can you post a configuration.nix where this can be reproduced? Something that can be `nix-build -E 'import <nixpkgs/nixos> { configuration = /the/config.nix }'`ed?
