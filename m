From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Tue, 12 Dec 2017 16:04:04 +0000
Message-ID: <32580.c351097074@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-351097074
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that did work.

This also did work `env WEBKIT_DISABLE_COMPOSITING_MODE=1 gnome-control-center online-accounts` just for reference if people needs it.

And, I do not have a hybrid thingy with intel/nvidia bumblebee. I have a stationary computer with built in intel and a separate nvidia-card.
