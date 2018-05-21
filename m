From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: liblgvnd fix for libGL.so in libpath
Date: Mon, 21 May 2018 08:17:00 +0000
Message-ID: <40150.c390585899@nixpkgs.nixlore.dev>
In-Reply-To: <40150@nixpkgs.nixlore.dev>
References: <40150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40150#issuecomment-390585899
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb  Note that there was previously some problem with Nvidia drivers, due to which `mesa` was removed from LD_LIBRARY_PATH

https://github.com/NixOS/nixpkgs/pull/26916

You now reintroduce `libGL` there - wouldn't that trigger similar problems?

CCing @cstrahan
