From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: add video and pdf preview options
Date: Mon, 07 Oct 2019 03:01:16 +0000
Message-ID: <70432.c538823551@nixpkgs.nixlore.dev>
In-Reply-To: <70432@nixpkgs.nixlore.dev>
References: <70432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70432#issuecomment-538823551
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the changes modify the configuration, we shouldn't have to *reinstall* the package just to modify the config. 
Maybe a wrapper would be better but they are not amazingly user friendly (compared to modules that appear in `man configuration.nix` for instance).

@mtrsk you can look at neovim for a wrapper example.
@ma27 Regarding your remark, maybe it would be best to prepare a home-manager module then ? @mtrsk  do you use home-manager (https://github.com/rycee/home-manager/) ? I so wish both projects could converge.
