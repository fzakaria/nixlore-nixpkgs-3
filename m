From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mendeley 1.19.1 crash
Date: Fri, 15 Nov 2019 21:08:12 +0000
Message-ID: <43461.c554528899@nixpkgs.nixlore.dev>
In-Reply-To: <43461@nixpkgs.nixlore.dev>
References: <43461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43461#issuecomment-554528899
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@waynee95 Yes doesn't work for me either. I'd recommend using flatpak for now:

configuration.nix:
`services.flatpak.enable = true;`

and the command
`flatpak run --filesystem=/data/papers/ com.elsevier.MendeleyDesktop`
