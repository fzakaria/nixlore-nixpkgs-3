From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-music 3.20 fails to load plugins
Date: Fri, 24 Nov 2017 01:51:26 +0000
Message-ID: <16729.c346721740@nixpkgs.nixlore.dev>
In-Reply-To: <16729@nixpkgs.nixlore.dev>
References: <16729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16729#issuecomment-346721740
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can no longer reproduce this. Instead I get the following error when I try to play a song:
```
Info <GstPbutils.DiscovererInfo object at 0x7f6f3402b900 (GstDiscovererInfo at 0x21a7550)>: error: gst-core-error-quark: Your GStreamer installation is missing a plug-in. (12)
02:46:38 WARNING	URI: file:///home/jtojnar/Music/Give%20My%20Love%20To%20London/01-give_my_love_to_london.mp3
02:46:38 WARNING	Error from element mpegaudioparse3: Internal data stream error.
02:46:38 WARNING	Debugging info:
     gstbaseparse.c(3597): gst_base_parse_loop (): /GstPlayBin:player/GstURIDecodeBin:uridecodebin0/GstDecodeBin:decodebin13/GstMpegAudioParse:mpegaudioparse3:
     streaming stopped, reason not-linked (-1)
```
