From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add packages for libzdb, libsearpc, ccnet, seafile-shared, and seafile-c...
Date: Thu, 27 Feb 2014 18:04:44 +0000
Message-ID: <1680.c36271606@nixpkgs.nixlore.dev>
In-Reply-To: <1680@nixpkgs.nixlore.dev>
References: <1680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1680#issuecomment-36271606
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to maintain these, please set `meta.platforms`, so it is built by Hydra and you are notified about it.

I didn't try to build/run, but the expressions look otherwise good.
