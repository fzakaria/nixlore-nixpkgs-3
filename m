From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tracking] aarch64 build on Packet Type 2A
Date: Sun, 26 Nov 2017 00:43:33 +0000
Message-ID: <31606.c346975919@nixpkgs.nixlore.dev>
In-Reply-To: <31606@nixpkgs.nixlore.dev>
References: <31606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31606#issuecomment-346975919
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR here incorporates some netboot patches I've had kicking around: https://github.com/NixOS/nixpkgs/pull/32031

After that PR merges, we should recycle the branch for further testing, as https://hydra.nixos.org/jobset/nixos/unstable-aarch64 is setup already.
