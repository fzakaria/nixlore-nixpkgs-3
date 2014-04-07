From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] No require file
Date: Mon, 07 Apr 2014 19:27:07 +0000
Message-ID: <2160.c39772669@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160#issuecomment-39772669
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1. Removing requireFile and all software (required) to use it is not nice to our users (and that includes me).

I hope we instead can set allowUnfree = false (like @edolstra suggests in #2134) to filter out these packages for people that don't want (to see) them. And still use requireFile when there is not other option.

@shlevy: A repo for "stuff with no expectation of anything working or being the right thing but still might be useful to share" sounds like a contradiction to me ;-)
