From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: include libiconv on darwin
Date: Sat, 30 Sep 2017 02:06:05 +0000
Message-ID: <29938.c333274779@nixpkgs.nixlore.dev>
In-Reply-To: <29938@nixpkgs.nixlore.dev>
References: <29938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29938#issuecomment-333274779
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed that ```libiconv``` is often needed on Mac. Would it make sense to have autoreconfHook add it automatically?

Cc: @Ericson2314
