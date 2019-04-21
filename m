From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura: weird non-deterministic corruption of larger meshes
Date: Sun, 21 Apr 2019 08:23:59 +0000
Message-ID: <59901.c485234249@nixpkgs.nixlore.dev>
In-Reply-To: <59901@nixpkgs.nixlore.dev>
References: <59901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59901#issuecomment-485234249
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the issue in #50407 has been fixed since openblas 0.3.4; at least the numpy devs seem to believe so: https://github.com/numpy/numpy/issues/12394#issuecomment-444179486

But yeah, it looks really similar to the bug in #50407 (i.e. https://github.com/xianyi/OpenBLAS/issues/1844).
