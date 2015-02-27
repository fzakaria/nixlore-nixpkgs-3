From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make fish easily configurable as a default shell
Date: Fri, 27 Feb 2015 21:31:21 +0000
Message-ID: <5331.c76475544@nixpkgs.nixlore.dev>
In-Reply-To: <5331@nixpkgs.nixlore.dev>
References: <5331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5331#issuecomment-76475544
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The syntax for fish is different, so instead of using `export <varname>=<value>`, you use `set -x <var-name> <value>`. I've been poking around and will try and come up with a reasonable fish script to set up the environment.
