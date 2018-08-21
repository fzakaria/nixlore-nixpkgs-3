From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Tue, 21 Aug 2018 02:17:12 +0000
Message-ID: <40878.c414527531@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-414527531
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to 7fc78862033683a8f5e6cbe1764f5bbb6dd726fb I am now able to use "nixos-rebuild build-vm" again (on NixOS 18.03). I can confirm the above patch (https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-390820048) fixes it. (I guess why it doesn't work on my physical laptop is due to some imperative changes in my $HOME.)

@hedning: Would you like to make a PR?
