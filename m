From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vdirsyncer fails to sync
Date: Thu, 04 Apr 2019 08:24:26 +0000
Message-ID: <58563.c479800639@nixpkgs.nixlore.dev>
In-Reply-To: <58563@nixpkgs.nixlore.dev>
References: <58563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58563#issuecomment-479800639
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which `vdirsyncer` do you get via `pip`?  Is it the old 0.16 branch or the new 0.17 one (which was mostly rewritten in rust)?  We have the latest git version of 0.17 in nixpkgs.  Unfortunately, [vdirsyncer is currently looking for a maintainer](https://github.com/pimutils/vdirsyncer/issues/790) so it might be some time before this bug is fixed.
