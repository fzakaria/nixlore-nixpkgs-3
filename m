From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa broken for speaker-test, aplay and mpv, but not for vlc and jack.
Date: Wed, 06 Feb 2019 09:06:21 +0000
Message-ID: <55025.c460948956@nixpkgs.nixlore.dev>
In-Reply-To: <55025@nixpkgs.nixlore.dev>
References: <55025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55025#issuecomment-460948956
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest unstable has the same issue:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.6, NixOS, 19.03pre168320.2d6f84c1090 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(bart): `""`
 - channels(root): `"nixos-19.03pre168320.2d6f84c1090"`
