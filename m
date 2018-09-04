From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: initrd/luks: make uuid specified devices discoverable
Date: Tue, 04 Sep 2018 04:17:31 +0000
Message-ID: <45998.c418236480@nixpkgs.nixlore.dev>
In-Reply-To: <45998@nixpkgs.nixlore.dev>
References: <45998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45998#issuecomment-418236480
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth yes, since that is still a filepath. The title could be better. This covers the usecase where one just writes the UUID label as in [Mounting at boot time](https://wiki.archlinux.org/index.php/Dm-crypt/System_configuration#crypttab)
