From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow: 1.9.0 -> 1.13.1
Date: Fri, 14 Jun 2019 08:38:08 +0000
Message-ID: <63114.c502022712@nixpkgs.nixlore.dev>
In-Reply-To: <63114@nixpkgs.nixlore.dev>
References: <63114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63114#issuecomment-502022712
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will still need to test if all dependencies are in place when built with CUDA support (later today). So far, I noticed that when built with GPU support, `ldd` shows that some of the dependencies cannot be found in `cuda*` space. Not sure if that is how it was before.
