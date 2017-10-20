From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Fri, 20 Oct 2017 02:19:03 +0000
Message-ID: <29628.c338087606@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#issuecomment-338087606
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7, I think my issue has to do with file permissions or similar. I've been successful using [this config](https://github.com/yurrriq/dotfiles/blob/4e09c142ffac4ec5903a94b57bcd26421df2128b/darwin-configuration.nix#L379-L382) and the following permissions. I'll have to check the setup on my work machine.

> -rw------- 1 mohacker 1.7K Mar 13  2017 /Users/mohacker/.ssh/docker_rsa
