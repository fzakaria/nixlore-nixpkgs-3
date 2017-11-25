From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Sat, 25 Nov 2017 14:08:50 +0000
Message-ID: <31982.c346942734@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#issuecomment-346942734
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 let's discuss the cargo git situation in the next PR, once rust itself has been updated. Basically it's not working either after the update so it will need to be investigated.

@orivej removed `--enable-clang`, can you give me the next failure?

@orivej @FRidh re-enabled bokeh but it's still failing for me on NixOS with sandbox enabled (EDIT: actually it's also failing on master for me). There is no maintainer for the package so either become a maintainer or I will mark it as broken.
