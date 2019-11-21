From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: clean up
Date: Thu, 21 Nov 2019 00:40:02 +0000
Message-ID: <73841.c556654956@nixpkgs.nixlore.dev>
In-Reply-To: <73841@nixpkgs.nixlore.dev>
References: <73841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73841#issuecomment-556654956
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we add a timeout argument to `nixosTests.installed-tests`? Or add `meta` argument and merge that? Or merge everything but the explicit arguments (https://github.com/NixOS/rfcs/pull/58 would help)?

Also I looked at adding sysprof-capture, but `sysprof`’s closure is just huge. Another candidate for scalpel.
