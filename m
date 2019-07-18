From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make mpv mpris plugin install script not as $out
Date: Thu, 18 Jul 2019 18:52:01 +0000
Message-ID: <64976.c512942078@nixpkgs.nixlore.dev>
In-Reply-To: <64976@nixpkgs.nixlore.dev>
References: <64976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64976#issuecomment-512942078
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the documentation you wrote, note that `packageOverrides` aren't preferreed anymore so it would be more appropriate to use `overlays.`. If you have any questions on that feel free to ask or consult the [manual](https://nixos.org/nixpkgs/manual/#chap-overlays).
