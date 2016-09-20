From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Inappropriate ioctl for device while reading flags on /var/empty" when /var/empty is on tmpfs
Date: Tue, 20 Sep 2016 17:10:53 +0000
Message-ID: <18781.c248367221@nixpkgs.nixlore.dev>
In-Reply-To: <18781@nixpkgs.nixlore.dev>
References: <18781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18781#issuecomment-248367221
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra https://github.com/NixOS/nixpkgs/pull/18365#commitcomment-19100105

Any objections going back to a symlink to empty nix store folder? It's going to work without these filesystem hiccups.
