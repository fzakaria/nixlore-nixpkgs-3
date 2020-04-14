From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I undefine a systemd option
Date: Tue, 14 Apr 2020 14:00:12 +0000
Message-ID: <84955.c613460382@nixpkgs.nixlore.dev>
In-Reply-To: <84955@nixpkgs.nixlore.dev>
References: <84955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84955#issuecomment-613460382
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @doronbehar here - we can't really keep track of all of systemd's defaults for each value, and can't "make them disappear" either (as we also support extending upstream-provided units) - and the behaviour should here definitely be consistent.

We should really ask the users to be more explicit. @nh2, @doronbehar, could one of you file a PR updating the docs in that regard?
