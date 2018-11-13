From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Tue, 13 Nov 2018 16:27:35 +0000
Message-ID: <50316.c438336500@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-438336500
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't actually tried setting `enable-cache no`  but just took  @dezgeg 's word for it that it only works if we set `ttls` to `0` .  We do the same when we enable `sssd`. I also elaborated this in the commit message but haven't actually tested this hypothesis.  I could also try fully disabling the caches.
