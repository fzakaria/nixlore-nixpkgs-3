From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezloader-remix: init at 4.3.0
Date: Mon, 13 Apr 2020 19:53:13 +0000
Message-ID: <85091.c613066502@nixpkgs.nixlore.dev>
In-Reply-To: <85091@nixpkgs.nixlore.dev>
References: <85091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85091#issuecomment-613066502
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I totally understand why it can't be merged in this state.

@mkg20001 and I tried to build it from source, and, from what I understood, it needs changes that he did to Nix to be merged. It does build on [MerOS](https://github.com/mercode-org/meros-nix/blob/master/pkgs/deezloader-remix/default.nix).

The Dropbox link comes from the pkgbuild on the AUR, since RemixDevs don't provide any direct link.

> It was suggested that a better location for this package might be the NUR.

Thanks for the suggestion, I'll try to put it there.

Should I close this PR?

Also I should go to the IRC channels more often...
