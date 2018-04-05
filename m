From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace ad-hoc output splitting hacks with multiple outputs
Date: Thu, 05 Apr 2018 15:57:14 +0000
Message-ID: <14693.c378985831@nixpkgs.nixlore.dev>
In-Reply-To: <14693@nixpkgs.nixlore.dev>
References: <14693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14693#issuecomment-378985831
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I definelly know how (and would like) to do it for pulseaudio, although  jack2 and ffado mutually depends on each other, and libOnly breaks this loop at least partially
