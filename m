From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of grub timeout
Date: Tue, 27 May 2014 19:06:14 +0000
Message-ID: <2776.c44320722@nixpkgs.nixlore.dev>
In-Reply-To: <2776@nixpkgs.nixlore.dev>
References: <2776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2776#issuecomment-44320722
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioning this in the Installation section of the NixOS manual should be sufficient. :book: RTFM FTW!
There is _no_ way to display the message, because the main point is having OS boot immediately, without any timeouts nor prompts.

Also we can adopt the part of Ubuntu's `grub.cfg` which makes sure that if the OS didn't boot properly, menu will be displayed next time with autoselection disabled. So if something really went wrong and the user panicked and forgot about the shift thing, he'll get the menu anyway.
