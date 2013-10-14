From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Login prompt appears over the status text while loading
Date: Mon, 14 Oct 2013 10:30:00 +0000
Message-ID: <1074.c26247057@nixpkgs.nixlore.dev>
In-Reply-To: <1074@nixpkgs.nixlore.dev>
References: <1074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1074#issuecomment-26247057
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Oct 14, 2013 at 03:04:46AM -0700, Domen Kožar wrote:

> It happens due to the fact systemd is async. Could still be improved though :)

There was a time where the first virtual console didn't have a login prompt.
