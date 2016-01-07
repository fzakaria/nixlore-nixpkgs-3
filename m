From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Linux Integrity Management NixOS module
Date: Thu, 07 Jan 2016 14:09:56 +0000
Message-ID: <12036.c169674560@nixpkgs.nixlore.dev>
In-Reply-To: <12036@nixpkgs.nixlore.dev>
References: <12036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12036#issuecomment-169674560
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468 that looks great, thanks! Do you happen to recall what's missing, if I wanted to pick it up and try to continue working on it? The biggest thing that stands out at first glance is that I don't think it turns on the kernel IMA config flag, right? Would you expect people to enable that manually when setting their machine configuration?

Also, the `TrustedGRUB` thing is appealing too, but this is more directly useful to me right now.
