From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octave: darwin fix
Date: Mon, 24 Oct 2016 04:20:59 +0000
Message-ID: <19816.c255645172@nixpkgs.nixlore.dev>
In-Reply-To: <19816@nixpkgs.nixlore.dev>
References: <19816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19816#issuecomment-255645172
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fltk` fix is good. I have a similar fix locally that I was going to PR soon. 

The `openblas` change seems strange to me. I've used `octave` on Darwin for a while now; what change introduced the new breakage?
