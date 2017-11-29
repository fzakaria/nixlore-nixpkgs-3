From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libmpack: fix darwin build
Date: Wed, 29 Nov 2017 03:07:52 +0000
Message-ID: <31759.r79726102@nixpkgs.nixlore.dev>
In-Reply-To: <31759@nixpkgs.nixlore.dev>
References: <31759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31759#pullrequestreview-79726102
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have replaced `-llua` with the solution recommended [here](https://github.com/luarocks/luarocks/wiki/Recommended-practices-for-Makefiles#avoid-compiler-assumptions) and already employed in 61c48d9c45254e36e4ecb58ce7c263dda13bd9a0.

Reviewed-by: orivej <orivej@users.noreply.github.com>
