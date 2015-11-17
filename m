From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-Log-Log4perl: 1.43 -> 1.46
Date: Tue, 17 Nov 2015 00:00:58 +0000
Message-ID: <11077.c157213516@nixpkgs.nixlore.dev>
In-Reply-To: <11077@nixpkgs.nixlore.dev>
References: <11077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11077#issuecomment-157213516
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a bit worried about the build failure but after looking into it a bit I'm pretty certain it is due to some unrelated change in master. I have verified using nox-review against the most recent unstable release (3087ef3) and log4perl and the packages depending on it all build fine.
