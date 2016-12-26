From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Mon, 26 Dec 2016 21:32:49 +0000
Message-ID: <21403.c269243141@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-269243141
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These sorts of features being part of NixOS modules itself spook me, and they may or may not be well founded fears. I worry about turning a safe operation (nixos-rebuild build / switch) in to one which can cause data loss (can this cause data loss?). I wonder about how changes in the specification are applied, and what support is there for rolling back.
