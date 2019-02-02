From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Sat, 02 Feb 2019 14:06:08 +0000
Message-ID: <54278.c459967681@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-459967681
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr Your list has Coq in it, it is because of the CoqIDE gtk application which indeed shows this segmentation fault behavior with a recent nixpkgs-unstable (11cf7d6e1ffd5fbc09a51b76d668ad0858a772ed).
