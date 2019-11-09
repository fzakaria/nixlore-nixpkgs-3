From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 09 Nov 2019 19:34:11 +0000
Message-ID: <36759.c552130146@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-552130146
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be a way to do it if you sed the source code of flutter so it tries using a lockfile that isn't in the nix store, otherwise unless you let the flutter install path to be rw which isn't a good thing to do regarding nix, you can't do it
