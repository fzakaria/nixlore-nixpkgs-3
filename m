From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses.ffsl: non-free
Date: Sat, 04 Nov 2017 13:44:51 +0000
Message-ID: <31210.c341898097@nixpkgs.nixlore.dev>
In-Reply-To: <31210@nixpkgs.nixlore.dev>
References: <31210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31210#issuecomment-341898097
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Oh great, haven't seen that! Thanks!

Most unfree packages have generic `meta.license = licenses.unfree`, but that can be eventually fixed (I already see a few specific unfree licenses in `lib/licenses.nix`).
