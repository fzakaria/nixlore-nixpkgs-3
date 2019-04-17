From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ejabberd: refactor module, add test
Date: Wed, 17 Apr 2019 05:22:07 +0000
Message-ID: <59731.c483941243@nixpkgs.nixlore.dev>
In-Reply-To: <59731@nixpkgs.nixlore.dev>
References: <59731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59731#issuecomment-483941243
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we use [`tmpfiles`](https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#) for e.g. creating `/var/lock/ejabberdctl` and then run the complete unit as the correct user? See also https://github.com/NixOS/nixpkgs/pull/56265.
