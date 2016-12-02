From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALPS TouchPad in absolute mode
Date: Fri, 02 Dec 2016 18:29:43 +0000
Message-ID: <20189.c264526472@nixpkgs.nixlore.dev>
In-Reply-To: <20189@nixpkgs.nixlore.dev>
References: <20189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20189#issuecomment-264526472
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you mean

    services.xserver.synaptics.enable = true;

It fixed the problem for me too. If this option is needed for touchpads, I don't get why it isn't proposed in the default `configuration.nix` file.
