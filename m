From: "saksmt" <saksmt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Wed, 25 Apr 2018 18:36:25 +0000
Message-ID: <24711.c384390685@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-384390685
X-GitHub-Login: saksmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vodkabot, I have XPS 15 (just like @lheckemann).

Loading of anything other than Intel as X module results in `EE no screens found`. I've also tried bbswitch with `options initial_state=1` - no luck, but I probably need to try to load it manually, enable nvidia power supply and then try to start X. There is also no setting in BIOS to permanently enable power supply for nvidia card
