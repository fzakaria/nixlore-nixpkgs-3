From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.9.1 -> 5.9.3
Date: Mon, 27 Nov 2017 10:29:39 +0000
Message-ID: <32100.c347140799@nixpkgs.nixlore.dev>
In-Reply-To: <32100@nixpkgs.nixlore.dev>
References: <32100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32100#issuecomment-347140799
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can I specify to apply a patch to a sub directory

One option is to add missing parent directories with the `addPrefixes` argument of `fetchpatch`.
