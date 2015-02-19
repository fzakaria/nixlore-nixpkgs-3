From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider bundling the .config file used to build the kernel as part of the linux-$(uname -r) package
Date: Thu, 19 Feb 2015 15:51:17 +0000
Message-ID: <6444.c75075591@nixpkgs.nixlore.dev>
In-Reply-To: <6444@nixpkgs.nixlore.dev>
References: <6444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6444#issuecomment-75075591
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One workaround is to do `modprobe configs`. You will then find the config file in `/proc/config.gz`.

But this only works if the system is running and you are logged into it and have `root` permissions.
