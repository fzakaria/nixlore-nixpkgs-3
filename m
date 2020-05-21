From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build numpy cross package for armv7 due to failure compiling gfortran needed in lapack and blas dependencies
Date: Thu, 21 May 2020 02:40:05 +0000
Message-ID: <88449.c631844196@nixpkgs.nixlore.dev>
In-Reply-To: <88449@nixpkgs.nixlore.dev>
References: <88449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88449#issuecomment-631844196
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not getting this in NixOS. It looks like a sandboxing issue.

Can you try running this:

https://github.com/NixOS/nix/issues/2636#issuecomment-500038359
