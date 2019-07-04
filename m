From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: wrap vspipe
Date: Thu, 04 Jul 2019 08:38:02 +0000
Message-ID: <63791.c508394832@nixpkgs.nixlore.dev>
In-Reply-To: <63791@nixpkgs.nixlore.dev>
References: <63791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63791#issuecomment-508394832
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the `vapoursynth.withPlugins` function still in question ? seems like the approach https://github.com/NixOS/nixpkgs/issues/64158 would be better in the long run. I guess it depends on how many plugins are available etc.
I am ok to merge this meanwhile, just wondering .
