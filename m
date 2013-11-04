From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add GNU Screen program module
Date: Mon, 04 Nov 2013 22:32:09 +0000
Message-ID: <1168.c27729549@nixpkgs.nixlore.dev>
In-Reply-To: <1168@nixpkgs.nixlore.dev>
References: <1168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1168#issuecomment-27729549
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's true that this module doesn't do much.

Still, I like having it. It's nice that users who are new to Nix can
discover /etc/screenrc from the configuration.nix man page and set it
without knowing how that's accomplished internally. Also, we might want
to configure default settings for screen some day.
