From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clementineFree segfaults
Date: Thu, 02 Nov 2017 22:27:24 +0000
Message-ID: <30894.c341576717@nixpkgs.nixlore.dev>
In-Reply-To: <30894@nixpkgs.nixlore.dev>
References: <30894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30894#issuecomment-341576717
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the plugin globally won't help, it has to be passed as an argument to the nix expression same as is done for `clementine`. However, `clementineFree` is the original (i.e: unwrapped) derivation. There should be a little refactor to the expression in order to allow the wrapping.
