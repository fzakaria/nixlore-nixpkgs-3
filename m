From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.re2 build fails
Date: Tue, 27 Feb 2018 14:17:02 +0000
Message-ID: <35701.c368891927@nixpkgs.nixlore.dev>
In-Reply-To: <35701@nixpkgs.nixlore.dev>
References: <35701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35701#issuecomment-368891927
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I just checked, and there seems to be a fix in the works: https://github.com/janestreet/re2/pull/24~~
They seem to have a new release (0.10.1) with the fix. I'm putting it in my PR.
In the meantime, https://github.com/NixOS/nixpkgs/issues/35701#issuecomment-368889251 should be a valid workaround.
