From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc, gcc: closure-size fixes for ARM targets
Date: Thu, 23 Jun 2016 17:00:48 +0000
Message-ID: <15867.c228114776@nixpkgs.nixlore.dev>
In-Reply-To: <15867@nixpkgs.nixlore.dev>
References: <15867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15867#issuecomment-228114776
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was also surprised this was even possible, the stdenv had code to prevent this

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix#L290

but now i see it was disabled
