From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Fri, 14 Apr 2017 21:54:23 +0000
Message-ID: <5829.c294244009@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-294244009
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Alright, cheers. I'll take a look at `boot.specialFilesystems` :+1: 
Regarding the serial console: the restrictive part here is hardware. I'm not sure it'd be viable on this set-up.  

That said, I do actually have a USB to DB9 serial adapter, and I even have an old VT220 terminal I could hook it up to. Just not sure if it'd see the USB interface as a serial port. Perhaps this is something I could look into.
