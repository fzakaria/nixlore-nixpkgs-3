From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 13 Dec 2022 21:36:26 +0000
Message-ID: <50209.c1349769165@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1349769165
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was working for me with upstream Poetry when I last looked at it. It’s a bit outdated, but does `poetry install` successfully:
> 
> https://gist.github.com/andersk/94423a8ccb57afe66bb731b487d29102

I don't think `poetry install` produces a package of the "current Python application" and install *this package*.

I am stuck at the step at turning the whole Zulip project into a Python package which I can deploy without keeping the whole Git source tree.
