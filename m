From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix qbittorent qmake build error
Date: Thu, 28 Apr 2016 18:00:37 +0000
Message-ID: <15056.c215511621@nixpkgs.nixlore.dev>
In-Reply-To: <15056@nixpkgs.nixlore.dev>
References: <15056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15056#issuecomment-215511621
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can do that, but I want to understand what the difference is. Can you
explain it to me? When should one use nativeBuildInputs vs. buildInputs?
On Apr 28, 2016 7:56 PM, "José Romildo Malaquias" notifications@github.com
wrote:

> Probably it is better to add qt5.qmakeHook to nativeBuildInputs instead
> of buildInputs.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/15056#issuecomment-215510428
