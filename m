From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wifi flakey on 16.09beta
Date: Thu, 08 Sep 2016 21:41:33 +0000
Message-ID: <18410.c245750620@nixpkgs.nixlore.dev>
In-Reply-To: <18410@nixpkgs.nixlore.dev>
References: <18410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18410#issuecomment-245750620
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this! I suspect this is a kernel issue, not a NixOS issue, and there are several upstream bugs already (links in [1]). I think we can close this here if you are OK with that? If anyone else has the same issue they'll still find your bug and your solution in Google.

[1]
http://askubuntu.com/questions/616119/unstable-wireless-with-intel-7260-iwlwifi-after-upgrade-to-15-04
