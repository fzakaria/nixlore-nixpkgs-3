From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stabilizing the updates
Date: Tue, 26 Feb 2013 19:41:28 +0000
Message-ID: <314.c14135201@nixpkgs.nixlore.dev>
In-Reply-To: <314@nixpkgs.nixlore.dev>
References: <314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314#issuecomment-14135201
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I somehow missed this comment. Are you sure? Why shouldn't we have there everything that gets built?

BTW, I've been using system-wide stdenv-updates without problems until today: my X unexpectedly crashed and refused to restart after using nvidia-settings to output on a projector (exactly in the moment you need things to just work). System log shows nothing useful (X server for display :0 terminated unexpectedly) and Xorg.log got lost after a double reboot. I haven't tried to reproduce yet.
