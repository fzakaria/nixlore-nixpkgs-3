From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Sat, 15 Sep 2018 16:59:38 +0000
Message-ID: <36948.c421599495@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-421599495
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to the failing builds of qtbase on i686-linux? (https://hydra.nixos.org/build/81376319/nixlog/1) If so, it would be awesome to get it in 18.09.

EDIT: Found the other issue that regarding qt5 which was closed for this one. That makes this PR a possible solution for the failing tests of 18.09 (#45960).
