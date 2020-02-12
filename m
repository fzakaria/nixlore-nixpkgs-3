From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 83: gparted-1.1.0: 1 advisory
Date: Wed, 12 Feb 2020 09:36:38 +0000
Message-ID: <79724.c585116472@nixpkgs.nixlore.dev>
In-Reply-To: <79724@nixpkgs.nixlore.dev>
References: <79724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79724#issuecomment-585116472
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like false positive.

https://seclists.org/fulldisclosure/2014/Dec/77
``` vulnerable version: <=0.14.1``` and we are shipping ```1.1.0```.
