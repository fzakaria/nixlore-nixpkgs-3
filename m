From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Started udev Wait for Complete Device Initialization (NixOS 17.03)
Date: Tue, 14 Mar 2017 12:27:41 +0000
Message-ID: <23729.c286406087@nixpkgs.nixlore.dev>
In-Reply-To: <23729@nixpkgs.nixlore.dev>
References: <23729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23729#issuecomment-286406087
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you say that the two problems I described are linked to each other then?

> Search your laptop model across the kernel bug tracker

I found [this issue](https://bugzilla.kernel.org/show_bug.cgi?id=194671) where the error messages look kind of similar even if my problem is much less critical (it's just a slowdown at boot).

> Update BIOS (often helps but check if you can rollback, just in case)

I'm not really feeling confident enough to do that, and given that the laptop is barely three month old, it shouldn't be needed, should it?

> you may get rid of errors but backlight buttons stop working

Actually, I already had problems with backlight buttons (even before I switched to 17.03) that I fixed manually in [my configuration](https://github.com/Zimmi48/dotfiles/blob/master/hp-elitebook-theo.nix). This backlight button problem seems to be the one described [here](https://bugzilla.kernel.org/show_bug.cgi?id=60670) BTW.
