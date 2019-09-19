From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 10+ days
Date: Thu, 19 Sep 2019 11:07:27 +0000
Message-ID: <69079.c533082086@nixpkgs.nixlore.dev>
In-Reply-To: <69079@nixpkgs.nixlore.dev>
References: <69079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69079#issuecomment-533082086
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected this and very confusingly it seems to be caused by 456c42c3e8787d83d577526af90263de9b3d512d

If I revert this commit on master the test passes
