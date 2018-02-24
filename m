From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Sat, 24 Feb 2018 11:52:03 +0000
Message-ID: <35464.c368223183@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-368223183
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure the path of the executable is correct?
I have `pinentry-program /run/current-system/sw/bin/pinentry-curses` in my config and it's working; I tried also pinentry-qt and pinentry-gtk and they all work ok.
