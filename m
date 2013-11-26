From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should cabal.mkDerivation reset modification times?
Date: Tue, 26 Nov 2013 17:41:50 +0000
Message-ID: <1280.c29314011@nixpkgs.nixlore.dev>
In-Reply-To: <1280@nixpkgs.nixlore.dev>
References: <1280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1280#issuecomment-29314011
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, we use many native tools on platforms like FreeBSD and
Darwin. That should be remedied, really, but no-one has expressed an
interest to work on this issue yet.

Related: https://github.com/NixOS/nixpkgs/issues/874
