From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sun, 15 Oct 2017 17:24:44 +0000
Message-ID: <29290.c336726887@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-336726887
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect that if an Asus system cannot switch off Nvidia GPU, it
has no other GPU wired to the video outputs.

Booting from a CD might help in terms of making sure… but maybe some
special tricks are necessary with that video card, then you need to find
a generic description and then adapt it to NixOS…
