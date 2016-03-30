From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkRemovedOptionModule: add replacement argument
Date: Wed, 30 Mar 2016 19:27:37 +0000
Message-ID: <14311.c203595352@nixpkgs.nixlore.dev>
In-Reply-To: <14311@nixpkgs.nixlore.dev>
References: <14311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14311#issuecomment-203595352
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, I get annoyed by single-line trace messages, but getting a whole page of text every time I run nixos-rebuild would be very bad...

Removing the option from the concerning config would fix that.
I don’t see why yet another online dependency is better than directly having the information directly available.
