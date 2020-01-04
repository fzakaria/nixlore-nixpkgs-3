From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jack Audio does not present any valid output devices
Date: Sat, 04 Jan 2020 02:13:19 +0000
Message-ID: <74742.c570748204@nixpkgs.nixlore.dev>
In-Reply-To: <74742@nixpkgs.nixlore.dev>
References: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742#issuecomment-570748204
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now I have an ad-hoc configuration I got roughly running about half an hour ago and probably like 100 tabs on JACK and related stuff open :P

I had to do some of the stuff here https://askubuntu.com/questions/224151/jack-server-could-not-be-started-when-using-qjackctl/232163 , mainly I tried the pasuspend thing (now I dont seem to need it??? - maybe the same JACK server has been running the whole time, IDK) and the other entry that mentions using fuser, but I really have no idea whats going on. Oh yeah, I had to set it to use the PCM device in qjackctl.

I installed pulseaudiofull and added myself to the jackaudio and audio groups, I don't know if the latter even does anything, and I enabled all the dbus stuff in qjackctl.

Basically I threw things and google at it till it kind of worked...
