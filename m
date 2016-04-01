From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: use ping/ping6 from the nix store
Date: Fri, 01 Apr 2016 14:30:25 +0000
Message-ID: <14242.c204417487@nixpkgs.nixlore.dev>
In-Reply-To: <14242@nixpkgs.nixlore.dev>
References: <14242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14242#issuecomment-204417487
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we use `ping` instead of hardcoding it? If I understand correctly ping won't work without setuid since it uses port under 1024?
