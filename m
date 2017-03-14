From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.03
Date: Tue, 14 Mar 2017 22:38:43 +0000
Message-ID: <23253.c286583735@nixpkgs.nixlore.dev>
In-Reply-To: <23253@nixpkgs.nixlore.dev>
References: <23253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23253#issuecomment-286583735
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked into tribler, both the current version (6.4.3) and the latest stable release (6.5.2) depend on wxPython 2.8, wich was removed in commit [253634c4acb7f29cae84065a4ba70f2bf0ccf582](https://github.com/NixOS/nixpkgs/commit/253634c4acb7f29cae84065a4ba70f2bf0ccf582). 
I suppose we should either bring back wxPython 2.8, mark tribler as broken, or upgrade it to a more recent beta version.
I volunteer to do any of these things if you want.
