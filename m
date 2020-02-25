From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netpbm does not install libnetpbm.so symlink
Date: Tue, 25 Feb 2020 22:41:20 +0000
Message-ID: <65096.c591110097@nixpkgs.nixlore.dev>
In-Reply-To: <65096@nixpkgs.nixlore.dev>
References: <65096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65096#issuecomment-591110097
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason netpbm is installing the symlink to `$prefix/sharedlib`. Will be fixed by #81063
