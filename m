From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when cross-building append-initrd-secrets
Date: Tue, 02 Oct 2018 20:43:56 +0000
Message-ID: <46847.c426423207@nixpkgs.nixlore.dev>
In-Reply-To: <46847@nixpkgs.nixlore.dev>
References: <46847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46847#issuecomment-426423207
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I inspected the .drv and it seems the system is set incorrectly to x86_64. Not sure how to override that…
