From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: Set speex-float-5 as default resample-method
Date: Fri, 31 May 2019 23:13:11 +0000
Message-ID: <62315.c497886855@nixpkgs.nixlore.dev>
In-Reply-To: <62315@nixpkgs.nixlore.dev>
References: <62315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62315#issuecomment-497886855
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems there is a reason why they've left this at 1
* https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues/310#note_44616

Also
> https://lists.freedesktop.org/archives/pulseaudio-discuss/2014-August/021362.html
> It's quite sad that the current default in PulseAudio was influenced by 
the needs of low-power embedded devices at the measurable expense of the 
sound quality on the typical desktop. Now, with plots, figures and 
knowledge in hand, we can fix it.
