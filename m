From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoinarmory: init at 0.96.1
Date: Sat, 12 Aug 2017 11:13:48 +0000
Message-ID: <27974.c321974772@nixpkgs.nixlore.dev>
In-Reply-To: <27974@nixpkgs.nixlore.dev>
References: <27974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27974#issuecomment-321974772
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, in my haste to revert the libfcgi surgery I was doing, I forgot to address that linking problem. I've now changed the fixup phase to patchelf the rpath properly.
