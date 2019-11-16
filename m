From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] vimPlugins.vimelette: init at 2019-05-02
Date: Sat, 16 Nov 2019 10:10:08 +0000
Message-ID: <73273.c554623424@nixpkgs.nixlore.dev>
In-Reply-To: <73273@nixpkgs.nixlore.dev>
References: <73273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73273#issuecomment-554623424
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either way, the vim-plugins update should not go to the stable channel. It might break things. I'm fine with backporting new packages (i.e. just the `vimlette` init, not the update), but I'm not sure what the general policy there is.
