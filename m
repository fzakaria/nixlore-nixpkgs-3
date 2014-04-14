From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: build with fluidsynth
Date: Mon, 14 Apr 2014 03:24:26 +0000
Message-ID: <2180.c40330694@nixpkgs.nixlore.dev>
In-Reply-To: <2180@nixpkgs.nixlore.dev>
References: <2180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2180#issuecomment-40330694
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's my fault at first place.
timidity not ported to 1.0 (the plugin not build), seem wildmidi replace it.
and IMO, midi support (even just play) in gst is far from practical, 
`fluiddec` is for testing purpose.

perhaps, we should just remove timidity and fluidsynth in gst-plugins-bad.
