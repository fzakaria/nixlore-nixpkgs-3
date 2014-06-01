From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree not working with Asus R9 280X
Date: Sun, 01 Jun 2014 16:11:32 +0000
Message-ID: <2803.c44781394@nixpkgs.nixlore.dev>
In-Reply-To: <2803@nixpkgs.nixlore.dev>
References: <2803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2803#issuecomment-44781394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yes, the logs look like xorg-server tried (free) ati driver, but kernel loaded the fglrx module.

Which branch did you use? Release or unstable/master? Did you restart when switching among those two possibilities? (kernel + module paths are only exchanged on reboot)
