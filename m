From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting LD_LIBRARY_PATH breaks meld, ansible, possibly any Python app in Nixpkgs that use lib-dynload
Date: Mon, 10 Aug 2015 14:56:35 +0000
Message-ID: <9186.c129481581@nixpkgs.nixlore.dev>
In-Reply-To: <9186@nixpkgs.nixlore.dev>
References: <9186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9186#issuecomment-129481581
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat you need `LD_LIBRARY_PATH` to pass through the wrapper from the caller? Or just the ability to set it for a given execution?
