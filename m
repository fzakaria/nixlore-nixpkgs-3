From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mplayer no pulseaudio support available
Date: Wed, 21 Feb 2018 15:18:04 +0000
Message-ID: <35258.c367359812@nixpkgs.nixlore.dev>
In-Reply-To: <35258@nixpkgs.nixlore.dev>
References: <35258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35258#issuecomment-367359812
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after more investigating, my root user had installed mplayer by hand with nix-env -i and that was the version that was being used by my normal version not the one that was installed via nixos-rebuild

pebkac
