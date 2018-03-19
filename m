From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: drop DSA support, fixes #33381
Date: Mon, 19 Mar 2018 19:08:54 +0000
Message-ID: <36937.c374331874@nixpkgs.nixlore.dev>
In-Reply-To: <36937@nixpkgs.nixlore.dev>
References: <36937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36937#issuecomment-374331874
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if we can only move this along by starting a deprecation cycle, I suppose we should guard it by an option that defaults to having DSA enabled, and issue a warning? That'll make a ton of noise for everyone, of course, but it will get the ball rolling, and then we can maybe get rid of it in a year?
