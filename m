From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xfce: add update script
Date: Mon, 13 Apr 2020 22:15:31 +0000
Message-ID: <84292.r392476766@nixpkgs.nixlore.dev>
In-Reply-To: <84292@nixpkgs.nixlore.dev>
References: <84292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84292#pullrequestreview-392476766
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything seems fine to me. But I'm not sure about adding `updateScript` to `all-packages.nix` only because it feels a bit "forcing" to me. I feel like a separate PR would be a better place for that.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
