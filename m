From: "gotcha" <gotcha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] vimPlugins.vimelette: init at 2019-05-02
Date: Sun, 17 Nov 2019 16:59:17 +0000
Message-ID: <73273.c554765195@nixpkgs.nixlore.dev>
In-Reply-To: <73273@nixpkgs.nixlore.dev>
References: <73273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73273#issuecomment-554765195
X-GitHub-Login: gotcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer  FTR
    
    $ nix-channel --list
    home-manager https://github.com/rycee/home-manager/archive/release-19.09.tar.gz
    nixpkgs https://nixos.org/channels/nixpkgs-19.09-darwin

Nevertheless, I guess that this PR might be closed as I now learned that I should be able to configure the plugin via `overlays` (which I am still trying to implement)
