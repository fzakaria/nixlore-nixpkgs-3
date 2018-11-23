From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Fri, 23 Nov 2018 17:05:30 +0000
Message-ID: <50959.c441287860@nixpkgs.nixlore.dev>
In-Reply-To: <50959@nixpkgs.nixlore.dev>
References: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959#issuecomment-441287860
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't actually run that command, I only ran `nix-env -i sage`, I included the `python2.7-matplotlib-2.2.3` (which FYI was already installed on my system when I decided to start plotting with Matplotlib) in case it wasn't drawn in by SageMath and was only on my system due to the packages I have installed in the past. I think this is, in fact, a Matplotlib issue and not a SageMath one as I have also not been able to get Matplotlib to plot plots handed to it by Julia, per #50415.
