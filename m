From: "LeCalicot" <LeCalicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: qt + glx broken / segfault / "Could not initialize GLX"
Date: Thu, 29 May 2025 08:56:46 +0000
Message-ID: <85866.c2918762098@nixpkgs.nixlore.dev>
In-Reply-To: <85866@nixpkgs.nixlore.dev>
References: <85866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85866#issuecomment-2918762098
X-GitHub-Login: LeCalicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue with the following conditions:

- nextcloud-client
- Home-manager + Lubuntu 22.04
- driver NVIDIA 535

Weirdly enough, the above fix helps me to launch nextcloud but then it crashes when I try to open a menu (=display a window). So the workaround does not work in my case.
