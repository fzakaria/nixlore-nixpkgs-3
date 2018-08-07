From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to show configs from `nested.clone` in the grub menu
Date: Tue, 07 Aug 2018 01:31:58 +0000
Message-ID: <44495.c410903725@nixpkgs.nixlore.dev>
In-Reply-To: <44495@nixpkgs.nixlore.dev>
References: <44495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44495#issuecomment-410903725
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too have had this issue in the past and had to use profiles which didn't really work so great.
I'm not even sure if `config.nested.children` and `config.nested.clone` are working as intended also.
