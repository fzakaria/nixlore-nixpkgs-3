From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hash mismatch for jmtpfs
Date: Fri, 17 Jul 2015 19:58:53 +0000
Message-ID: <8857.c122395809@nixpkgs.nixlore.dev>
In-Reply-To: <8857@nixpkgs.nixlore.dev>
References: <8857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8857#issuecomment-122395809
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcbrand I wonder if you updated just before the new channel was created (15-Jul-2015 03:07). If you try again, or include the output of `nixos-version` we can be sure. The new channel has the binary, which means it shouldn't download a zip file of the source either.
