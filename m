From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.moto's dependencies collide with each other
Date: Tue, 23 Jul 2019 19:57:54 +0000
Message-ID: <65287.c514360524@nixpkgs.nixlore.dev>
In-Reply-To: <65287@nixpkgs.nixlore.dev>
References: <65287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65287#issuecomment-514360524
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the `jsondiff` executable in the `jsondiff` package is deprecated. I therefore suggest patching out the entry from the entry points:
https://github.com/xlwings/jsondiff/blob/v1.2.0/setup.py#L24
