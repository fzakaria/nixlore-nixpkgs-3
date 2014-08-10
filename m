From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to set 'allowUnfree = true;'
Date: Sun, 10 Aug 2014 07:36:30 +0000
Message-ID: <2998.c51708510@nixpkgs.nixlore.dev>
In-Reply-To: <2998@nixpkgs.nixlore.dev>
References: <2998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2998#issuecomment-51708510
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is (on a channel). Just the docs were updated not to suggest doing it. In any case, it seems much more practical to set that option persistently if you want to use unfree stuff (instead of appending the argument every time you e.g. update that package). You can do that (as suggested) in `~/.nixpkgs/config.nix` or, on NixOS, in your `configuration.nix`.
