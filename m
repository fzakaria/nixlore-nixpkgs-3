From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CUPS version bump.
Date: Thu, 12 Jun 2014 09:29:51 +0000
Message-ID: <2906.c45847794@nixpkgs.nixlore.dev>
In-Reply-To: <2906@nixpkgs.nixlore.dev>
References: <2906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2906#issuecomment-45847794
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, having this brand-new cups without avahi is somewhat crazy. Why don't we pass avahi as a build input?

Personally I'm interested mostly in network printing (although I'm considering migrating my printserver to NixOS one day, but not right now), so it seems that this PR is fine as it neither enhances nor breaks somewhat broken right now local printing while bringing a newer cups version.
Unfortunately updating cups involves a number of gtk and qt related rebuild, I'll keep you posted.
