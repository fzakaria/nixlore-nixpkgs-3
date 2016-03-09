From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tar references gzip out of the path.
Date: Wed, 09 Mar 2016 11:23:28 +0000
Message-ID: <13783.c194248352@nixpkgs.nixlore.dev>
In-Reply-To: <13783@nixpkgs.nixlore.dev>
References: <13783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13783#issuecomment-194248352
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's perfectly fine for `tar` to have optional dependencies on various compressors to be found at run-time. That's not a bug, IMHO.
