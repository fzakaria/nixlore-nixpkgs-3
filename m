From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sun, 29 Mar 2015 00:49:39 +0000
Message-ID: <7047.c87335511@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87335511
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this:

```
$ nix-build -A ffmpeg
error: while evaluating the attribute ‘configureFlags’ of the derivation ‘ffmpeg-2.5.4’ at /Users/ht/src/nixpkgs/pkgs/development/libraries/ffmpeg/generic.nix:276:3:
while evaluating ‘verFix’ at /Users/ht/src/nixpkgs/pkgs/development/libraries/ffmpeg/generic.nix:206:32, called from /Users/ht/src/nixpkgs/pkgs/development/libraries/ffmpeg/generic.nix:372:6:
attempt to call something which is not a function but a boolean, at /Users/ht/src/nixpkgs/pkgs/development/libraries/ffmpeg/generic.nix:372:14
```
