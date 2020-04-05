From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build on latest master if compiled with a AMD EPYC 7401P CPU
Date: Sun, 05 Apr 2020 21:14:38 +0000
Message-ID: <84283.c609484462@nixpkgs.nixlore.dev>
In-Reply-To: <84283@nixpkgs.nixlore.dev>
References: <84283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84283#issuecomment-609484462
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproducibly get the build to fail on said box with a "AMD EPYC 7401P 24-Core Processor", even with `--options cores 1`. (Linux 5.5.9)
