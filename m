From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: can't find frei0r-plugins (and other missing dependencies)
Date: Mon, 19 Mar 2018 10:53:16 +0000
Message-ID: <29614.c374172631@nixpkgs.nixlore.dev>
In-Reply-To: <29614@nixpkgs.nixlore.dev>
References: <29614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29614#issuecomment-374172631
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming this for "frei0r".


@davidak 
Can't confirm for "breeze" icons, I am on kde5 release, amd64, install 17.09 with upgrade to 18.03 channel.

FFmpeg can be installed via "ffmpeg-full".  
genisoimage/mksiof can be installed via "cdrkit".  

I don't plan making dvds, so I am omitting the dvd dependency (using smplayer/smtube for video players).
