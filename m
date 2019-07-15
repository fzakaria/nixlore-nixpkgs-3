From: "mexisme" <mexisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.11 fails with crypto/x509 and cgo
Date: Mon, 15 Jul 2019 21:02:20 +0000
Message-ID: <56348.c511568800@nixpkgs.nixlore.dev>
In-Reply-To: <56348@nixpkgs.nixlore.dev>
References: <56348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56348#issuecomment-511568800
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to note that by upgrading go, it now works fine for me:
> 
> upgrading 'go-1.11.5' to 'go-1.12.6'

Interestingly, this is what I had thought when I originally updated, but seems like I wasn't using anything that needed crypto (e.g. SSL).
