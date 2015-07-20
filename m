From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre fails to build (QT incompatibility?)
Date: Mon, 20 Jul 2015 11:52:33 +0000
Message-ID: <7897.c122861734@nixpkgs.nixlore.dev>
In-Reply-To: <7897@nixpkgs.nixlore.dev>
References: <7897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7897#issuecomment-122861734
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually figured that out not long after I left the comment.  Oh, well, I don't understand why the `propagatedBuildInput` for `clientform` doesn't seem to produce the desired result.
