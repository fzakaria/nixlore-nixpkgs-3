From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: default useSandbox to true
Date: Tue, 14 Feb 2017 18:45:23 +0000
Message-ID: <22767.c279797167@nixpkgs.nixlore.dev>
In-Reply-To: <22767@nixpkgs.nixlore.dev>
References: <22767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22767#issuecomment-279797167
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a policy decision, really. I think keeping sandboxes on is a better default, more in keeping with the "nix philosophy" as I interpret it, and will also get more people caring about the sandbox speed and offering to fix it 😉
