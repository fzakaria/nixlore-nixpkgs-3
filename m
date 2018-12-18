From: "shibumi" <shibumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WireGuard with Networkd: netdev could not be created: Operation not supported
Date: Tue, 18 Dec 2018 19:09:26 +0000
Message-ID: <51874.c448334677@nixpkgs.nixlore.dev>
In-Reply-To: <51874@nixpkgs.nixlore.dev>
References: <51874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51874#issuecomment-448334677
X-GitHub-Login: shibumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i solved the issue on fedora. The reason was the kernel modules were not loaded.
