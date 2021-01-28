From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpc.statd runs as root - it shouldn't
Date: Thu, 28 Jan 2021 19:39:41 +0000
Message-ID: <63756.c769326715@nixpkgs.nixlore.dev>
In-Reply-To: <63756@nixpkgs.nixlore.dev>
References: <63756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63756#issuecomment-769326715
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is still an issue on `20.09` as I see 
`Jan 28 19:34:55 nixos rpc.statd[2468]: Running as root.  chown /var/lib/nfs to choose different user`
