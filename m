From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Tue, 22 Mar 2016 19:19:37 +0000
Message-ID: <14019.c199972354@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-199972354
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't mean that this patch should be upstreamed or something, this will be a NixOS specific patch obviously.

Sorry, I meant, it will work if you're using Nix on NixOS, but it won't work if you're using Nix on Ubuntu or Nix on Arch (for example). Of course it won't be upstreamed.

> Well, I won't argue about NixOS decision (because I'm not a NixOS user), but I'd suggest that you guys can at least patch gtk3 to make the environment variable of gtk3 uses it own "prefix", e.g. changing it to GTK3_IM_MODULE_FILE. (and GTK3_DATA_PREFIX, for the case in your link). IMHO, coinstallability of gtk2/3 is still important right now.

I agree with you 100%, and I have proposed that solution before, but it was rejected by the GTK maintainers because it breaks compatibility with upstream GTK.
