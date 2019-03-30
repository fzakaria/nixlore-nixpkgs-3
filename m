From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cracklib: 2.9.6 -> 2.9.7, generate dictionary from wordlists
Date: Sat, 30 Mar 2019 21:09:01 +0000
Message-ID: <56805.c478289556@nixpkgs.nixlore.dev>
In-Reply-To: <56805@nixpkgs.nixlore.dev>
References: <56805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56805#issuecomment-478289556
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it complains about the `.gz` file, the fix seems to work (at least `echo foobar | cracklib-check` complains about the `.gz` file without the fix, but works with it).
