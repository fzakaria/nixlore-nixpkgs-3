From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make coreutils build on osx 10.0.8
Date: Fri, 06 Sep 2013 07:55:59 +0000
Message-ID: <902.c23924594@nixpkgs.nixlore.dev>
In-Reply-To: <902@nixpkgs.nixlore.dev>
References: <902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/902#issuecomment-23924594
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I somehow missed this request. It looks like some impurity (some compilers/libs going through OK). It was accepted upstream, so I see no problem with it. It's a stdenv rebuild for darwin, but I agree it's fit for master straightaway (I'll restrict it to cause no rebuilds on other platforms).

One more thing before pushing: is it still the case that coreutils-8.21 don't build on darwin and we have to use 8.19?
