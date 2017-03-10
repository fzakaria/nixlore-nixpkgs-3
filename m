From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt 5.7 / qt-installer-framework: Init at 2.0.3
Date: Fri, 10 Mar 2017 15:52:57 +0000
Message-ID: <23620.c285705019@nixpkgs.nixlore.dev>
In-Reply-To: <23620@nixpkgs.nixlore.dev>
References: <23620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23620#issuecomment-285705019
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, let me retract my previous comment. This package may come from the same source as the Qt libraries, but it is versioned differently and released on a different schedule, so it needs to go into `mkLibsForQt5`.
