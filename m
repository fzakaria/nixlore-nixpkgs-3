From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Thu, 25 Jul 2019 20:28:33 +0000
Message-ID: <65001.c515201948@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-515201948
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Can you reproduce this bug with plain nspawn containers?

That would be a huge effort to setup. In NixOS it's just a few lines :)

Since the problem is that systemd start too many things at the same time, they should provide a solution. It's maybe not nspawn related, just plain systemd unit config. I'm not an expert in that.
