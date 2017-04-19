From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable pulseaudio by default
Date: Wed, 19 Apr 2017 22:54:13 +0000
Message-ID: <25030.c295480989@nixpkgs.nixlore.dev>
In-Reply-To: <25030@nixpkgs.nixlore.dev>
References: <25030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25030#issuecomment-295480989
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the reason is that Nixpkgs is more general purpose than just serving the needs of NixOS.  Pulseaudio's merits aside, it probably makes sense to enable it for a general-purpose package set. If packages were not built with pulseaudio support, toggling the NixOS option would incur a huge rebuild whereas now you just get some annoying warnings, much less painful and easier to rectify :)
