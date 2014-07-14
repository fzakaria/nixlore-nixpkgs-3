From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improvements to handing vim and vim plugins
Date: Mon, 14 Jul 2014 16:11:14 +0000
Message-ID: <3122.c48920244@nixpkgs.nixlore.dev>
In-Reply-To: <3122@nixpkgs.nixlore.dev>
References: <3122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3122#issuecomment-48920244
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since @tailhook's changes source /etc/vimrc (and /etc/vim/vimrc), I am fine with eliminating the wrapper.
Compared to the wrapper, this seems to be a preferred solution (as mentioned in #959).

I have applied these changes on my local nixpkgs and tested that vim compiles, runs and that my /etc/vimrc gets read.
