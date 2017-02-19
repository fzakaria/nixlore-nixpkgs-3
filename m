From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: disable OCR by default
Date: Sun, 19 Feb 2017 01:00:22 +0000
Message-ID: <22943.c280887015@nixpkgs.nixlore.dev>
In-Reply-To: <22943@nixpkgs.nixlore.dev>
References: <22943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22943#issuecomment-280887015
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vapoursynth it's a tool for video manipulation and post-production. The OCR function it's definitely not a main feature and has a very specific use case (it works on text-only frames); so I think the priority here is space-saving. Also, not really a valid reason, but I added this package because I needed to run scripts in mpv and I might be the only one using it.
