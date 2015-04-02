From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: prosody service - rename 'enabled' to 'enable'
Date: Thu, 02 Apr 2015 19:17:44 +0000
Message-ID: <7032.c89014780@nixpkgs.nixlore.dev>
In-Reply-To: <7032@nixpkgs.nixlore.dev>
References: <7032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7032#issuecomment-89014780
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could s.o. help me with the `rename.nix`?
How can I define a wildcard? I'd like to do something like
`++ obsolete' [ "services" "prosody" "virtualHosts" "*" "enabled" ]`
