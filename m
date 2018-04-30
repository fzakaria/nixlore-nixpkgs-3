From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: '-fno-strict-overflow'-warnings litter certain builds on darwin
Date: Mon, 30 Apr 2018 00:48:25 +0000
Message-ID: <39687.c385295618@nixpkgs.nixlore.dev>
In-Reply-To: <39687@nixpkgs.nixlore.dev>
References: <39687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39687#issuecomment-385295618
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LOL that is a lot. It is definitely not just Nixpkgs that is doing this though (https://github.com/jedisct1/libsodium/issues/201). We can definitely set ```-Wno-unused-command-line-argument``` but that runs the risk of disregarding legitimate cases of that warning.
