From: "mixmixmix" <mixmixmix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Wed, 27 Jan 2021 10:07:51 +0000
Message-ID: <35464.c768177717@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-768177717
X-GitHub-Login: mixmixmix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried restarting and different settings suggested here. I was using gpg with pinentry-curses without issues until today when I updated packages and I get "No pinentry" error. 

Not sure even where to start. I don't understand why gpg doesn't read the `gpg-agent.conf` file nor why it doesn't just use default `pinentry` that works if I type it in a console. 

Clearly gpg-related environment on NixOS is a bit different than on other distros. Is there any documentation that would help explain what is the correct way of configuring it? 

This issue was closed when @ysndr "got it kinda working", but it keeps coming back with every update.

Thanks for any directions,
M
