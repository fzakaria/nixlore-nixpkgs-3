From: "espg" <espg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.numpy: consistent mklSupport attribute
Date: Thu, 12 Mar 2020 07:11:00 +0000
Message-ID: <74894.c598039501@nixpkgs.nixlore.dev>
In-Reply-To: <74894@nixpkgs.nixlore.dev>
References: <74894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74894#issuecomment-598039501
X-GitHub-Login: espg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...does this new overlay method enable mkl for scipy as well? I've not had a problem getting numpy to use mkl via an override, but scipy always defaults to openblas...
