From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] MinGW: Enable C++ threads with mcfgthreads
Date: Tue, 12 Nov 2019 06:46:16 +0000
Message-ID: <73195.c552758660@nixpkgs.nixlore.dev>
In-Reply-To: <73195@nixpkgs.nixlore.dev>
References: <73195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73195#issuecomment-552758660
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty neat as it will likely allow to build `rocksdb`, however, we should note the following somewhere I believe:

> This project uses a number of undocumented NT system calls for efficiency reasons and may be broken in future Windows versions.
> The author gives no warranty for this project. Use it at your own risk.

I'm not sure what implications this might or might not incur wrt to building and distributing binaries for windows.
