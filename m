From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: add gptfdisk as a dependency
Date: Fri, 07 Jun 2019 17:32:46 +0000
Message-ID: <62757.c499972493@nixpkgs.nixlore.dev>
In-Reply-To: <62757@nixpkgs.nixlore.dev>
References: <62757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62757#issuecomment-499972493
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix things as proposed for gnome-disk-utility, note there's more utilities that are expected like this
* https://github.com/storaged-project/libblockdev/blob/master/tests/utils.py#L72

Wouldn't really make sense to carry a patch to hardcode everything though.
