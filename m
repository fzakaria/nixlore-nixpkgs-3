From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Sun, 22 May 2016 16:54:05 +0000
Message-ID: <9903.c220842988@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-220842988
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to boot a successfull build with `services.xserver.videoDrivers = [ "fglrx" ];` (coming from `ati_unfree`) and kernel 4.6 which did not work. Trying 4.6 with `ati_unfree` now. Update: ati unfree with 4.6 failed.

---

Maybe I have to clearify: Kernel 4.6 with `fglrx` builds fine, but the X server doesn't start properly (the logs say that it exited successfully... it doesn't bring up my i3).
