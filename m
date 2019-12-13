From: "sboehler" <sboehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: enable vsock connections
Date: Fri, 13 Dec 2019 07:19:22 +0000
Message-ID: <75581.c565331271@nixpkgs.nixlore.dev>
In-Reply-To: <75581@nixpkgs.nixlore.dev>
References: <75581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75581#issuecomment-565331271
X-GitHub-Login: sboehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that setting the default to virtualisation.hypervGuest.enable might break the setup of people who do use RDP but have not set up enhanceded session mode at the moment (some setup is needed on the windows side of things for vsock to work). Therefore false is a much safer default.
