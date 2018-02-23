From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] pkgs: pulseaudio -> pressureaudio; nixos: override when running a daemon
Date: Fri, 23 Feb 2018 08:05:51 +0000
Message-ID: <35374.c367938084@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374#issuecomment-367938084
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set `config.pulseaudio = true` in my config, all that's left is to rebuild everything and see what will happen when the whole system uses fake pulseaudio.
