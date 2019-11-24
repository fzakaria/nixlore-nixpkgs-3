From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: fix glava wants to load shaders from /etc/xdg/glava
Date: Sun, 24 Nov 2019 17:22:37 +0000
Message-ID: <74052.r321974079@nixpkgs.nixlore.dev>
In-Reply-To: <74052@nixpkgs.nixlore.dev>
References: <74052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74052#pullrequestreview-321974079
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works fine on my end, if `~/.config/glava` doesn't exist then it defaults to the derivation's shaders but still works normally if `~/.config/glava` exists.

Reviewed-by: eadwu <eadwu@users.noreply.github.com>
