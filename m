From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS builds failing
Date: Wed, 30 Dec 2015 10:34:54 +0000
Message-ID: <12030.c167974724@nixpkgs.nixlore.dev>
In-Reply-To: <12030@nixpkgs.nixlore.dev>
References: <12030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12030#issuecomment-167974724
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of. It would help, of course, if the `ghcjs` developers could commit their builds to a particular Stackage LTS package set. If they did, then we could build `ghcjs` using that package set, too, and then those kind of version-mismatch problems would be a thing of the past.
