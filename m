From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mesa updates! 10.2.9 -> 10.4.4
Date: Mon, 16 Feb 2015 20:44:02 +0000
Message-ID: <6367.c74569654@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367#issuecomment-74569654
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is my lack of understanding speaking but when I run `find /nix/store/*mesa-noglu-10.2.9* -name '*egl*'` none of the results are in `-drivers/`. Same from the other prespective:
`libEGL.so -> /nix/store/m1pbnsg9iw0jhb4z0smjsmqvjds3kzlr-mesa-noglu-10.2.9/lib/libEGL.so` in `/run/opengl-driver/`.

What am I supposed to see?
