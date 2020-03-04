From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Wed, 04 Mar 2020 02:04:53 +0000
Message-ID: <81207.c594278080@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-594278080
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this lead me to believe some sort of config file has hardcoded paths to the old output.
As in, the config files point to the original output that generated ~/.config/ulauncher, which may have been garbage collected since then?

If so, that's a tricky. Do you recommend patching ulauncher in this PR to address the bug?
