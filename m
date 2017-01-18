From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is there both an `intel-gpu-tools` and an `xorg.intelgputools`?
Date: Wed, 18 Jan 2017 18:01:48 +0000
Message-ID: <21976.c273551828@nixpkgs.nixlore.dev>
In-Reply-To: <21976@nixpkgs.nixlore.dev>
References: <21976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21976#issuecomment-273551828
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not.  @pSub: I guess the separate expression is easier for you to maintain so the xorg version should be removed?
