From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make_ext4fs: init at unstable-2017-05-21
Date: Sun, 04 Dec 2022 22:52:44 +0000
Message-ID: <67744.c1336538824@nixpkgs.nixlore.dev>
In-Reply-To: <67744@nixpkgs.nixlore.dev>
References: <67744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67744#issuecomment-1336538824
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. look and see who is the upstream, nowadays
2. update the package if needed
3. plan to sent the changes to upstream

OpenWRT went through a *weird phase* in the past few years with LEDE forking off, and then merging back.

Then, as far as making things more reproducible, that is another goal: we probably want to invest in better expressions to make disk images, rather than just update the multiple messy ones we have. Though that is another goal for another time.
