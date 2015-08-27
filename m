From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: rename *-wrapper and *-full attributes to *-with-packages
Date: Thu, 27 Aug 2015 14:14:01 +0000
Message-ID: <9181.c135447169@nixpkgs.nixlore.dev>
In-Reply-To: <9181@nixpkgs.nixlore.dev>
References: <9181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9181#issuecomment-135447169
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm totally for some renaming here - I'm just not sure `-with-packages` is the right wording. As far as I know, `-with-packages` usually marks a derivation as extendable with packages, without default to any of them. (Emacs does it like this)

Maybe we should drop `gnuradio-osmosdr` and just do a `gnuradio` and a `gnuradio-full` attribute.
