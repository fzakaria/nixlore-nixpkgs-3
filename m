From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree doesn't support xorg-server 1.16
Date: Tue, 09 Dec 2014 11:49:21 +0000
Message-ID: <5266.c66271354@nixpkgs.nixlore.dev>
In-Reply-To: <5266@nixpkgs.nixlore.dev>
References: <5266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5266#issuecomment-66271354
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I'm for a separate xorg-server derivation because almost all xorg-server updates will break ati_unfree.

I'll test ati_unfree without dcd2590 this evening
