From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysql.package needs to be set, but does not appear in man configuration.nix
Date: Mon, 25 Jun 2018 08:37:41 +0000
Message-ID: <10917.c399875769@nixpkgs.nixlore.dev>
In-Reply-To: <10917@nixpkgs.nixlore.dev>
References: <10917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10917#issuecomment-399875769
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. It is possible to mark options as default, in this case this seems to have been a bug where `package` had no default. Having a `package` option for services is customary; as a first step I suggest adding a section documenting such patterns to the wiki, somewhere around https://nixos.wiki/wiki/NixOS_Modules
