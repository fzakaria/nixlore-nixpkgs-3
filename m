From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breeze-plymouth: allow usage of custom logo
Date: Wed, 25 Sep 2019 13:17:21 +0000
Message-ID: <69357.c535017409@nixpkgs.nixlore.dev>
In-Reply-To: <69357@nixpkgs.nixlore.dev>
References: <69357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69357#issuecomment-535017409
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the logo does indeed need to be in there: https://github.com/KDE/breeze-plymouth/blob/f775fdc322d4bfca46c61871b1e7f9c64df0d9d6/breeze/breeze.script.cmake#L46
