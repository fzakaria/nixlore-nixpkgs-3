From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Fri, 24 Aug 2018 16:12:38 +0000
Message-ID: <5829.c415807208@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-415807208
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, uh well, @P-E-Meunier , @ilyaigpetrov I have #33686 which (in this case coincidentally) changes the UEFI bootloader to grub.

Could any of you having the issue try with an installer image built from that PR and report back?

(It's going to be merged anyway for 18.09 I'm pretty confident, but having such a report could be useful to track another pro for switching to grub.)

EDIT: pinged the wrong `ilya*`.
