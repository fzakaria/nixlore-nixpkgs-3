From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add vit
Date: Tue, 07 Jul 2015 20:01:51 +0000
Message-ID: <8653.c119319050@nixpkgs.nixlore.dev>
In-Reply-To: <8653@nixpkgs.nixlore.dev>
References: <8653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8653#issuecomment-119319050
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed two fixups. The thing is: the vit install still does not find the `Curses` perl package in the configure phase. Don't know why, though. If someone can provide patches, I'll happily merge them (and do fixup, but give credit to the contributor, of course)!
