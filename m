From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 11 Sep 2019 10:52:13 +0000
Message-ID: <61321.c530328533@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-530328533
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 2019-09-11 at 03:49 -0700, Jörg Thalheim wrote:
> I think this update might broke systemd --user for me. I am using
> lightdm as a login manager.

What kind of error are you running into? My user session has been
working like before. I am running a bunch of services (through home-
manager) in my user session.
