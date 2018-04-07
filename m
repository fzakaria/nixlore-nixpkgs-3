From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer: Plugins are not found
Date: Sat, 07 Apr 2018 11:35:05 +0000
Message-ID: <10559.c379463063@nixpkgs.nixlore.dev>
In-Reply-To: <10559@nixpkgs.nixlore.dev>
References: <10559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10559#issuecomment-379463063
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to report that my issue was not this bug, but bug in KDE plugin system #27050, which was only present in 17.09 release (not present in 18.03) and for 17.09 the community helped me craft a workaround.

It seems that the bug applies to gst-play-1.0, and it needs a wrapper to actually see the environment, as in the post of @mdorman.
