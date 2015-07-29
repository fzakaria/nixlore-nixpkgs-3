From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: confusion using JACK with PulseAudio
Date: Wed, 29 Jul 2015 06:42:08 +0000
Message-ID: <9036.c125859025@nixpkgs.nixlore.dev>
In-Reply-To: <9036@nixpkgs.nixlore.dev>
References: <9036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9036#issuecomment-125859025
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK... I don't think there's a way to configure that. The user can use pavucontrol to set the default device to the JACK sink and manually move existing playback applications over to the JACK sink, and these settings apparently persist. I'm not sure there is anything nixpkgs can do.
