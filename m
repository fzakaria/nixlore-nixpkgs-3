From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Mon, 02 May 2016 17:06:43 +0000
Message-ID: <14860.c216294298@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-216294298
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like the idea of listing the supported alternatives for module options :+1: personally I'd prefer nixos-option to list them and not having to look them up in a man page but that would probably be easy to add.

I'm just not sure if the options should be hard-coded into the module. Maybe the package should be able to link itself to a module (-option) (something like `meta.provides = [ services.xyz.package ]`)?
