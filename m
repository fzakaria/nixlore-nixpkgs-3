From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Tue, 18 Oct 2016 09:43:15 +0000
Message-ID: <19629.c254458721@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-254458721
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm on a recent nixos-unstable (`17.03.git.5bf15b0 (Gorilla)`). My guess is that it's something to do with e7ded267bd39f8509c7c4ab2927c6aec9d567540, so I'll look into that. Removing patches seems like a bad thing, since I rely on patches.
