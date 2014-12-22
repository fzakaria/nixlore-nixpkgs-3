From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gnome icons (fixes issue #5330).
Date: Mon, 22 Dec 2014 11:31:06 +0000
Message-ID: <5435.c67827626@nixpkgs.nixlore.dev>
In-Reply-To: <5435@nixpkgs.nixlore.dev>
References: <5435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5435#issuecomment-67827626
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me locally. Strace tells me it pulls in

/nix/store/1c58j1nvqlljvf6cnvl5a5gywmfj6x11-gdk-pixbuf-2.30.8/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache

and I assume this comes from one of the dependencies, but haven't traced it. Would you prefer an explicit dependency?
