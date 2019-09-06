From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: passwordless admin for wheel with polkit
Date: Fri, 06 Sep 2019 18:15:30 +0000
Message-ID: <68218.r285022876@nixpkgs.nixlore.dev>
In-Reply-To: <68218@nixpkgs.nixlore.dev>
References: <68218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68218#pullrequestreview-285022876
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks alright, definitely annoying to do this everytime!

I think almost everyone wants this on, but there may be some cases where you don't. Maybe we need a ```polkit.passwordlessWheel``` option or something similar. I bet there are more polkit rules out there for other things as well. Might want to scrape them from some other distro to get more comprehensive

Anyway, this one looks good for now!

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
