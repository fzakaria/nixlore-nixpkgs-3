From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: nix-shell with buildEnv is broken
Date: Fri, 27 Nov 2015 10:50:10 +0000
Message-ID: <11303.c160111745@nixpkgs.nixlore.dev>
In-Reply-To: <11303@nixpkgs.nixlore.dev>
References: <11303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11303#issuecomment-160111745
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested, and indeed it's fixed. They aren't gc-ed anymore either.
