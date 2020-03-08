From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Sun, 08 Mar 2020 19:57:35 +0000
Message-ID: <81833.c596245493@nixpkgs.nixlore.dev>
In-Reply-To: <81833@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#issuecomment-596245493
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with this last commit, appimage-run doesn't need special (and hidden) option to run the script, so default behavior is how appimage-run users use it, so now it's easier to understand and hack.  

Edit, so now, you can even do that : 
`appimage-run -w /home/genesis/.cache/appimage-run/0447c38529b8b443e93a1724c370b944dbaf7490c8a42495d2ac2d41ee76f7a3/`

This illustrate that we can now improve the wrap() for both in same time.
