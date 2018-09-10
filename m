From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.8 -> 3.0
Date: Mon, 10 Sep 2018 11:55:34 +0000
Message-ID: <46444.c419886863@nixpkgs.nixlore.dev>
In-Reply-To: <46444@nixpkgs.nixlore.dev>
References: <46444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46444#issuecomment-419886863
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But since 18.09 isn't out yet it may be fine?

Well the reason we have a feature-freeze ~one month before release is to make sure everything that will be released is thouroughly tested. Regressions should be avoided, which is why I think we usually only include bug fixes and minor upgrades from that point. That is very important for libraries, however I think for end-user applications we can be a bit more lenient. Your argument is a good one.

@samueldr what do you think?
