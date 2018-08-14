From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] thunderbird: pass less non-standard flags
Date: Tue, 14 Aug 2018 17:00:57 +0000
Message-ID: <38943.c412943611@nixpkgs.nixlore.dev>
In-Reply-To: <38943@nixpkgs.nixlore.dev>
References: <38943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38943#issuecomment-412943611
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would not build for me.  I've pushed two new commits on top of it that get it building and basically working:

https://github.com/jerith666/nixpkgs/tree/thunderbird-config-flags
c56165f4 Merge remote-tracking branch 'channels/nixos-unstable' into thunderbird-config-flags
c68c3015 thunderbird: add libpulseaudio build input, disable tests

Only issue I've noticed is that pushing the "play" button in the preferences dialog to test the new-mail sound doesn't work.  But I'm not sure it did before those changes either.
