From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: /dev/fuse should have fuse group
Date: Tue, 09 Sep 2014 12:38:57 +0000
Message-ID: <4011.c54962455@nixpkgs.nixlore.dev>
In-Reply-To: <4011@nixpkgs.nixlore.dev>
References: <4011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4011#issuecomment-54962455
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have the module loaded, I only did `nix-env -i sshfs-fuse`. It works fine with the module, but would be nice to have it automatically loaded on boot.
At the moment this can only be done through `/etc/nixos/configuration.nix` when it should be automatic.
