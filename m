From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: 2.0.2 -> 2.0.6
Date: Thu, 31 Oct 2019 07:37:03 +0000
Message-ID: <72342.c548249319@nixpkgs.nixlore.dev>
In-Reply-To: <72342@nixpkgs.nixlore.dev>
References: <72342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72342#issuecomment-548249319
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe.  I was able to reproduce the problem building `gnome3.gnome_desktop` fd9cfc4db512f41612727a4a4fe0303fe8f67bef describes with itstool 2.0.4, but I was _not_ able to reproduce it with itstool 2.0.6.  I.e., if 2.0.6 had been available when fd9cfc4db512f41612727a4a4fe0303fe8f67bef was committed, bumping to 2.0.6 (and python3) instead of reverting to 2.0.2 would have fixed the `gnome3.gnome_desktop` build problem just as well.
