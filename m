From: "MichelV69" <MichelV69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Wed, 05 Jun 2024 17:39:57 +0000
Message-ID: <59364.c2150609022@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-2150609022
X-GitHub-Login: MichelV69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continues to be an issue in  : `system.stateVersion = "24.05";`

That's a bit disappointing, because it's causing a lot of annoyance in setting up a simple 2 Master / 3 Worker build
