From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: enable multimedia support by default
Date: Wed, 18 Mar 2020 16:05:32 +0000
Message-ID: <82807.c600718775@nixpkgs.nixlore.dev>
In-Reply-To: <82807@nixpkgs.nixlore.dev>
References: <82807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82807#issuecomment-600718775
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix path-info -S` closure size:
Before:
`/nix/store/igl0s3kbwbw4qsli2ddddhchh358mjw3-tor-browser-bundle-bin-9.0.6	  635461480`
After:
`/nix/store/5lkqlc017p58vnjvm34vk78zkzwkwkzc-tor-browser-bundle-bin-9.0.6	  696314464`
