From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add xf86-video-amdgpu
Date: Sun, 21 Aug 2016 16:05:08 +0000
Message-ID: <17682.c241265966@nixpkgs.nixlore.dev>
In-Reply-To: <17682@nixpkgs.nixlore.dev>
References: <17682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17682#issuecomment-241265966
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's experimental in a different sense than usual though, in that it adds support for new hardware without touching anything existing. In this it's quite similar to staging kernel drivers, which we already do build.

Notice however that I may have no idea what I'm talking about (maybe this switch does change the behaviour for already supported cards).
