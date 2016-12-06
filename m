From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Tue, 06 Dec 2016 13:50:47 +0000
Message-ID: <20656.c265154023@nixpkgs.nixlore.dev>
In-Reply-To: <20656@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#issuecomment-265154023
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with `1.13.0-rc3` and using `overrideDerivation` instead, introducing `docker-proxy`.
I also update `tini` and make sure we can build `tini-static`. I'm not sure it's the right way to do it though ?
