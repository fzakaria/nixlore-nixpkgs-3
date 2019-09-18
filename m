From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faudio, wine, vkd3d: add faudio 19.10 and vkd3d 1.1 to wine
Date: Wed, 18 Sep 2019 09:34:42 +0000
Message-ID: <68952.c532605487@nixpkgs.nixlore.dev>
In-Reply-To: <68952@nixpkgs.nixlore.dev>
References: <68952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68952#issuecomment-532605487
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Sep 18, 2019 at 01:18:05AM -0700, marius851000 wrote:

> There is a problem when I try to replace rev = "19.09" by rev = version, saying this variable does not exist.
> 

`stdenv.mkDerivation rec {` for that.
