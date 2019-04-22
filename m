From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree + linux 4.9.x + GNOME3 = Unable to run X server
Date: Mon, 22 Apr 2019 01:51:01 +0000
Message-ID: <49726.c485301170@nixpkgs.nixlore.dev>
In-Reply-To: <49726@nixpkgs.nixlore.dev>
References: <49726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49726#issuecomment-485301170
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with Linux 4.9, LightDM and **Xfce**!

But the benchmark was extremely bad!

With pantheon desktop and linux 4.14, the glmark2 Score is 3473.
With Xfce, linux 4.9 and ati_unfree, the glmark2 Score is 1043.

So with this setup, the open source driver has way better performance. Might be different with another GPU.
