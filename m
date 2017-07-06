From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nfs-utils.service executes /bin/true???
Date: Thu, 06 Jul 2017 19:47:41 +0000
Message-ID: <27185.c313500079@nixpkgs.nixlore.dev>
In-Reply-To: <27185@nixpkgs.nixlore.dev>
References: <27185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27185#issuecomment-313500079
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think NixOS uses that service file does it? We generally manage the content of the service files almost entirely through the NixOS module system, so it's quite possible someone just didn't notice it there.
