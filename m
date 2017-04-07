From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs-0.4.8-gxdeps broken on unstable
Date: Fri, 07 Apr 2017 13:44:06 +0000
Message-ID: <24704.c292539970@nixpkgs.nixlore.dev>
In-Reply-To: <24704@nixpkgs.nixlore.dev>
References: <24704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24704#issuecomment-292539970
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like the builder is impure? No reason for a build to be reaching out to HTTP URLs...
