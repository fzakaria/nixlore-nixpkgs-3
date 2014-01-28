From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix tigervnc ctrl-* keys, eg ctrl-c ctrl-v ctrl-d by applying patch to fltk
Date: Tue, 28 Jan 2014 15:13:15 +0000
Message-ID: <1498.c33486729@nixpkgs.nixlore.dev>
In-Reply-To: <1498@nixpkgs.nixlore.dev>
References: <1498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1498#issuecomment-33486729
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the fltk part. With autoreconfHook it won't build; whitespace is fixed.

As for tigervnc, I agree that fetching stuff from @MarcWeber's URI is strange in official nixpkgs.
