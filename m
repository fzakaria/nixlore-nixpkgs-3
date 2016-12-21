From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker network / socket issues
Date: Wed, 21 Dec 2016 10:13:11 +0000
Message-ID: <11478.c268485495@nixpkgs.nixlore.dev>
In-Reply-To: <11478@nixpkgs.nixlore.dev>
References: <11478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11478#issuecomment-268485495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker is also missing the modprobe binary - usually such firewall modules are automatically loaded by iptables but maybe we could add the binary to the paths to silence the warning.
