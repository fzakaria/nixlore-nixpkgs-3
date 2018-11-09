From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgcli: 1.11.0 -> 2.0.0
Date: Fri, 09 Nov 2018 14:41:19 +0000
Message-ID: <49853.c437379238@nixpkgs.nixlore.dev>
In-Reply-To: <49853@nixpkgs.nixlore.dev>
References: <49853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49853#issuecomment-437379238
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thanks for your review, I didn't know about nix-review. I believe I've fixed the errors
+ xonsh: 0.6.8 -> 0.8.3 : tested on NixOS and Darwin
+ pythonPackages.ptpython: 0.41 -> 2.0.4 : tested on NixOS and Darwin

also ipython5 and ipython6 only work with prompt_toolkit 1.x and don't have plans to upgrade to prompt_toolkit 2. ipython7 (not yet in nixpkgs) works prompt_toolkit 2.
