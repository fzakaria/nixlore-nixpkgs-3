From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-libre_latest: update automatically; fix build
Date: Mon, 16 Dec 2019 13:26:05 +0000
Message-ID: <75741.c566059811@nixpkgs.nixlore.dev>
In-Reply-To: <75741@nixpkgs.nixlore.dev>
References: <75741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75741#issuecomment-566059811
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems good to me @alyssais, but I'm not sure about adding to `pkgs/os-specific/linux/kernel/update.sh`. Maintainers of kernel have to be ok with picking up this one, as it makes it update the libre one.
