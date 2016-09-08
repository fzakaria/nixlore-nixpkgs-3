From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add x11 service for unclutter-xfixes
Date: Thu, 08 Sep 2016 15:46:09 +0000
Message-ID: <18398.c245641912@nixpkgs.nixlore.dev>
In-Reply-To: <18398@nixpkgs.nixlore.dev>
References: <18398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18398#issuecomment-245641912
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not try the exact behavior, but `Requisite` sounded appropriate to me. I expect `clutter` to fail anyway when `display-manager` stops / fails / restarts, so it's not really that important whether it's propagated by systemd. But feel free to try and report what happens :+1: 

Apart from this, if you look at the `redshift` service that's quite similar, it will get merged even if it's not perfect.. :disappointed: 

By the way: doesn't this need the `DISPLAY` variable set?
