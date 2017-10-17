From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Tue, 17 Oct 2017 17:41:41 +0000
Message-ID: <30434.c337310035@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-337310035
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can do it by running:
>
> ```
> with import <nixpkgs> {};
> stdenv.mkDerivation {
>   name = "foo";
>   buildCommand = ''
>     /bin/sh -c 'touch $out'
>   '';
> }
> ```
>
> and fixing your /bin/sh until it works.

I don't understand what this means.
