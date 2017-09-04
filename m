From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix magic-wormhole
Date: Mon, 04 Sep 2017 07:27:15 +0000
Message-ID: <28947.c326886209@nixpkgs.nixlore.dev>
In-Reply-To: <28947@nixpkgs.nixlore.dev>
References: <28947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28947#issuecomment-326886209
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, I'll make those fixes.

About the package upgrades, I understand you, but I don't think that's a good approach. I believe it makes the total workload much greater for everybody. Now I have a problem that I can't test my changes to package X because some package Y is in a broken state. And when I try to fix Y, I can't do it because some other package Z is also broken. I think it would be much less work for everybody if the person writing the package upgrade also made sure it worked (to some extent at least). If someone doesn't have time for that, perhaps he/she can ask others. For instance, the actual package maintainer probably and if none of those, some other group of general package maintainers. Or if there's a lot packages to upgrade, perhaps some call for that: one issue listing everything that should be upgraded and then pinging everyone that's a potential volunteer and then the work can be shared in that issue. Or something better. Anyway, I deeply appreciate your significant efforts for nixpkgs.
