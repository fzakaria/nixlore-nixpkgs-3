From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The bluedevil shows no adapters when using KDE5 on 15.09 branch
Date: Thu, 25 Feb 2016 07:08:51 +0000
Message-ID: <13417.c188646092@nixpkgs.nixlore.dev>
In-Reply-To: <13417@nixpkgs.nixlore.dev>
References: <13417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13417#issuecomment-188646092
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not backport the conditional of switching to bluez5 when using
> kde5.

Please feel free to do so. It is however, not that trivial. @ttuegel has done a huge amount of work on kde 5 between what is in 15.09 and what is in unstable now. There is talk on the mailing list of preparing for the next release. I cannot see any urgent need to back port this as it does not affect security. I do not run 15.09 and so have no way to test, or the time to confirm that it would even work.
