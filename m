From: "jcleng" <jcleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install NixOS without internet connection
Date: Tue, 13 Sep 2022 15:46:53 +0000
Message-ID: <27252.c1245602806@nixpkgs.nixlore.dev>
In-Reply-To: <27252@nixpkgs.nixlore.dev>
References: <27252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27252#issuecomment-1245602806
X-GitHub-Login: jcleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jcleng @nkichukov
> 
> Hi,
> 
> I solved the problem by following these steps:
> 
> * Disable Wired connection
> * Enable Wi-fi and configure ip and dns manually
> * Restart services network-interfaces.target and network-online.target
> * Close and reopen the Calamares installer

I think what I need is no network for installation,offline install, rather than network for installation
