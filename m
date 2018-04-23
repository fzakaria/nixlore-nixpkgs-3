From: "xylo" <xylo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify is broken
Date: Mon, 23 Apr 2018 12:44:09 +0000
Message-ID: <39208.c383561732@nixpkgs.nixlore.dev>
In-Reply-To: <39208@nixpkgs.nixlore.dev>
References: <39208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39208#issuecomment-383561732
X-GitHub-Login: xylo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using NixOS but I discovered the same bug with the spotify client since my last update:

> what():  set_option: Cannot assign requested address

So the latest 64 bit version of the spotify deb seems to be broken (at least for users of libcurl3): 
* https://community.spotify.com/t5/Desktop-Linux/1-0-77-core-dumps/m-p/4451694
* https://community.spotify.com/t5/Desktop-Linux/Spotify-apt-hangs-on-startup-in-Ubuntu-18-04/m-p/4461877
