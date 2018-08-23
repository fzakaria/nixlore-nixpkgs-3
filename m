From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hoogle itself cannot be built using `ghcWithHoogle`
Date: Thu, 23 Aug 2018 13:56:44 +0000
Message-ID: <41279.c415422971@nixpkgs.nixlore.dev>
In-Reply-To: <41279@nixpkgs.nixlore.dev>
References: <41279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41279#issuecomment-415422971
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this is still a problem with GHC 8.4.3. GHC 8.6.1 fails due to dependency `stm` missing.
