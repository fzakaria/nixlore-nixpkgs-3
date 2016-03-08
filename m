From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer: Plugins are not found
Date: Tue, 08 Mar 2016 11:14:04 +0000
Message-ID: <10559.c193732467@nixpkgs.nixlore.dev>
In-Reply-To: <10559@nixpkgs.nixlore.dev>
References: <10559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10559#issuecomment-193732467
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's questionable whether this is desirable.

We've had a similar discussion about python packages. In the case of similar plugins there's also the possibility that the version combination might make them incompatible; upstream packages typically assume that the packaging system ensures consistency, so this may result in ugly failures.
