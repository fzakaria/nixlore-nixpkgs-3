From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrony: 2.1.1 -> 2.2 & service improvements
Date: Fri, 04 Sep 2015 02:20:19 +0000
Message-ID: <8758.c137627486@nixpkgs.nixlore.dev>
In-Reply-To: <8758@nixpkgs.nixlore.dev>
References: <8758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8758#issuecomment-137627486
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I'm working on packaging `linuxptp` and its `timemaster` service, which runs either `ntpd` or `chrony` as a slave process. I'll probably cherry-pick some patches from this PR into my branch.
