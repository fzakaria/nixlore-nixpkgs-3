From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: correct sysconfdir
Date: Fri, 21 Dec 2018 01:58:02 +0000
Message-ID: <52592.c449213121@nixpkgs.nixlore.dev>
In-Reply-To: <52592@nixpkgs.nixlore.dev>
References: <52592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52592#issuecomment-449213121
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if the NixOS module does not support configuration, users should still be able to use `environment.etc.[…]` option. Since patching it like fwupd is quite simple, I suggest we do that instead.
