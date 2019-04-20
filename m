From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't remove channel with nix-channel
Date: Sat, 20 Apr 2019 18:58:10 +0000
Message-ID: <54313.c485151227@nixpkgs.nixlore.dev>
In-Reply-To: <54313@nixpkgs.nixlore.dev>
References: <54313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54313#issuecomment-485151227
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what the `nix-info` command output means.  For `nix-channel`, the name before the space in the output of `nix-channel --list` is authoritative as far as I know.

I am unfamiliar with home-manager, but there is a file called `nix-channels` in your config which explicitely lists a `nixos-unstable` channel.  Maybe home-manager will always pull in that channel again because of that?
