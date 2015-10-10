From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: Does not work since I'm on kernel 4.*, worked with 3.18.*
Date: Sat, 10 Oct 2015 17:39:35 +0000
Message-ID: <10203.c147111948@nixpkgs.nixlore.dev>
In-Reply-To: <10203@nixpkgs.nixlore.dev>
References: <10203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10203#issuecomment-147111948
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer: Sounds weird, nixos should build everything (like @cransom says). I've recently had some issues with virtualbox lockups on linux 3.18 (https://github.com/NixOS/nixpkgs/issues/9912), but no issues with the `vboxdrv` missing (as far as I can tell).
