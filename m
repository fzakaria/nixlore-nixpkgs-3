From: "Lqp1" <Lqp1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should nixos-rebuild switch --upgrade update all channels?
Date: Sat, 25 Jul 2020 09:23:22 +0000
Message-ID: <44360.c663833503@nixpkgs.nixlore.dev>
In-Reply-To: <44360@nixpkgs.nixlore.dev>
References: <44360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44360#issuecomment-663833503
X-GitHub-Login: Lqp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I was a bit surprised with this too.
I use mainly stable channel, but use also 1 package from unstable channel (for syncthing) on my home box. I enabled auto updates and noticed this particulier package was never upgraded, and finally had a version bellow the stable one (because I explicitely asked for unstable).

Maybe this should be futher documented or we should have an option in auto update feature to refresh all channels?

Or did anyone find a workaround for this?

Thanks
