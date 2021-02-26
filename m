From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Fri, 26 Feb 2021 13:44:55 +0000
Message-ID: <76779.c786656394@nixpkgs.nixlore.dev>
In-Reply-To: <76779@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#issuecomment-786656394
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds with libtgvoip already present in nixpkgs, but yields same results in the call test. Either both libraries are broken, or telega can't use them properly.

Next stop would be trying to build libtgvoip from tdesktop/Telegram/ThirdParty/libtgvoip, but it is built with automake now, and I have any more time today to spend.

@adisbladis can you please try to build tdesktop's libtgvoip?
