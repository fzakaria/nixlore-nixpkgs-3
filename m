From: "hajdak" <hajdak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish shell displays ? instead of Powerline symbols
Date: Tue, 22 Jan 2019 08:09:51 +0000
Message-ID: <54418.c456306788@nixpkgs.nixlore.dev>
In-Reply-To: <54418@nixpkgs.nixlore.dev>
References: <54418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54418#issuecomment-456306788
X-GitHub-Login: hajdak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it has. Hack NerdFont Mono:
https://github.com/ryanoasis/nerd-fonts/blob/master/patched-fonts/Hack/Regular/complete/Hack%20Regular%20Nerd%20Font%20Complete%20Mono.ttf 

I have tested it in Alacritty and Gnome Terminal.

On the same setup Fish displays symbols correctly when executed directly from Ubuntu, Junest or from Linuxbrew.
