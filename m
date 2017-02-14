From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: default useSandbox to true
Date: Tue, 14 Feb 2017 19:20:32 +0000
Message-ID: <22767.c279807198@nixpkgs.nixlore.dev>
In-Reply-To: <22767@nixpkgs.nixlore.dev>
References: <22767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22767#issuecomment-279807198
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the purity issue is a pretty big deal, but mostly outside of NixOS, so I'm not too hung up on this 😄 lack of default purity on darwin and non-NixOS linuxes can be very annoying, leading to countless hours of wasted time because some build tool "helpfully" decided to pick up something from the host's FHS filesystem.
