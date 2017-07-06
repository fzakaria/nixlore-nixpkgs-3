From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Full does not provide pip while it says it does
Date: Thu, 06 Jul 2017 07:51:05 +0000
Message-ID: <27109.c313323044@nixpkgs.nixlore.dev>
In-Reply-To: <27109@nixpkgs.nixlore.dev>
References: <27109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27109#issuecomment-313323044
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stefano-m thanks for the report. We've disabled building `pip` as part of Python. Instead, you can use `python.pkgs.pip`. The symlinks are indeed a bug, I'll have a look at that later.
