From: "denibertovic" <denibertovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to package bluepy
Date: Fri, 28 Feb 2020 22:52:29 +0000
Message-ID: <81330.c592765893@nixpkgs.nixlore.dev>
In-Reply-To: <81330@nixpkgs.nixlore.dev>
References: <81330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81330#issuecomment-592765893
X-GitHub-Login: denibertovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's vendoring in a C dependency and compiling it sigh..... we would want to swap that out for one from nixpkgs but I'm not sure how. Given that there aren't any tests I'm not sure we can know if the version from nixpkgs (which might differ from the one vendored in) would even work.
