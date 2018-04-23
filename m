From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify is broken
Date: Mon, 23 Apr 2018 23:13:27 +0000
Message-ID: <39208.c383751540@nixpkgs.nixlore.dev>
In-Reply-To: <39208@nixpkgs.nixlore.dev>
References: <39208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39208#issuecomment-383751540
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, someone [here](https://community.spotify.com/t5/Desktop-Linux/Spotify-apt-hangs-on-startup-in-Ubuntu-18-04/m-p/4462130/highlight/true#M16345) came up with [an LD_PRELOAD hack](https://gist.github.com/mdierolf/7751f9c4535a6d402438e219617cf4c3), which seems to work for me.

Overriding setsockopt isn't the nicest thing, but then, what about this application is?
