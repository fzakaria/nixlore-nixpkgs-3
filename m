From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPXE cannot be built with `PRIVKEY` make flag
Date: Mon, 20 Jan 2020 09:00:47 +0000
Message-ID: <78079.c576174309@nixpkgs.nixlore.dev>
In-Reply-To: <78079@nixpkgs.nixlore.dev>
References: <78079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78079#issuecomment-576174309
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the cause, ipxe does't yet support ECDSA keys.
