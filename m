From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nfs-utils.service executes /bin/true???
Date: Thu, 06 Jul 2017 18:29:24 +0000
Message-ID: <27185.c313480601@nixpkgs.nixlore.dev>
In-Reply-To: <27185@nixpkgs.nixlore.dev>
References: <27185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27185#issuecomment-313480601
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs to call `${coreutils}/bin/true`  instead.
