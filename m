From: "71" <71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Tue, 30 Oct 2018 22:02:37 +0000
Message-ID: <45345.c434486453@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-434486453
X-GitHub-Login: 71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any update on this? Hopefully we'll get it for `19.03`.

Since I haven't seen this mentioned anywhere else, I'd just like to add another reason why changing a config at boot can be important: switching kernels. In my case, I use the same SSD on two computers, but one of them needs a few kernel patches, while the other does not, which is why I'd like to choose at boot whether I use the patched kernel or not.

In any case, thank you all for your work! I really like discovering everything NixOS is capable of.
