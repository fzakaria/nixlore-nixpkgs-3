From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkbvalidate does not consult the services.xserver.xkbDir option
Date: Tue, 02 Oct 2018 22:16:45 +0000
Message-ID: <31138.c426449104@nixpkgs.nixlore.dev>
In-Reply-To: <31138@nixpkgs.nixlore.dev>
References: <31138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31138#issuecomment-426449104
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThomasMader thank you! I have finally got it to actually work. There is still a little problem though: if `i18n.consoleUseXkbConfig` is true the loadkeys command fails with a strange error: 

    too many (136) entries on one line

[custom-layout.nix](https://maxwell.ydns.eu/ipfs/QmXRNJb3Gxpjv1i7Y5SLHT8aKEtNLPfSmcjUQjU5afpUmx)
