From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Add NVIDIA optimus option to allow external GPUs
Date: Tue, 23 Apr 2019 23:47:10 +0000
Message-ID: <59856.c486014310@nixpkgs.nixlore.dev>
In-Reply-To: <59856@nixpkgs.nixlore.dev>
References: <59856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59856#issuecomment-486014310
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default enabling it shouldn't be a problem + I updated the code to do that.

If it's enabled by default do we still need the option to disable it? It seems like a safe conservative choice to leave it in case someone finds problems or doesn't want to allow it.
