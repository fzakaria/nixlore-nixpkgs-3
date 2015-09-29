From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claws-mail-3.12.0: Won't build against webkitgtk2, missing icu
Date: Tue, 29 Sep 2015 18:26:23 +0000
Message-ID: <10099.c144146512@nixpkgs.nixlore.dev>
In-Reply-To: <10099@nixpkgs.nixlore.dev>
References: <10099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10099#issuecomment-144146512
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!  I'm waiting for webkit to build to test this out now.  I
investigated Claws futher and found that building even the 3.11.1 tag
from git instead of the release tarball exhibits this problem, not
sure what to conclude from that though.  Maybe the switch from
automake 1.14(.x) to 1.15 is what's doing it (the failure cases of
"claws 3.12 || local autoconf run" line up).
