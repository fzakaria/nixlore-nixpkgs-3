From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: module depends on sudo
Date: Fri, 15 May 2020 04:02:11 +0000
Message-ID: <87695.c629012903@nixpkgs.nixlore.dev>
In-Reply-To: <87695@nixpkgs.nixlore.dev>
References: <87695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87695#issuecomment-629012903
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by b7ddd316f1ba041c0d9f79973996f097708681fb, though #84146 remains relevant.
