From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 22:50:47 +0000
Message-ID: <84117.c618080004@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-618080004
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whoops, did not notice that one as i muted it beforehand since it'd sound all crackely because of the framerate. I'll add `alsaLib`, thanks again

I had a similar problem with Citra, but it has another audio output engine `sdl2` which worked. Looks like we can fix that issue in that package too :)
