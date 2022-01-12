From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Wed, 12 Jan 2022 01:35:25 +0000
Message-ID: <62353.c1010541742@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-1010541742
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/macports/macports-ports/pull/9451 ~~upstream openssh 8.4p1 supports apple keychain~~ both macports and brew have now dropped keychain support in their openssh packages.
