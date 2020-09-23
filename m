From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No validation for environment.gnome3.excludePackages
Date: Wed, 23 Sep 2020 00:23:20 +0000
Message-ID: <24667.c697050050@nixpkgs.nixlore.dev>
In-Reply-To: <24667@nixpkgs.nixlore.dev>
References: <24667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24667#issuecomment-697050050
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mvnetbiz that looks good to me. I didn't test it, but I can testify that geary, which I wanted to get rid of for a while now can be get rid of with `programs.geary.enable = false`.
