From: "allgreed" <allgreed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: workrave: cannot change settings
Date: Sun, 02 Aug 2020 12:27:11 +0000
Message-ID: <56077.c667667909@nixpkgs.nixlore.dev>
In-Reply-To: <56077@nixpkgs.nixlore.dev>
References: <56077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56077#issuecomment-667667909
X-GitHub-Login: allgreed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering what would be a good solution to this - a Nixos module for workrave [that installs workrave and the dconf package] seams a bit like an overkill and doesn't solve the problem of non-persisting settings in other apps. On the other hand a documentation entry just doesn't feel right as in contributing to idiosyncratic Nixos magic. Would runtime dependency make any sense?

I'd happily do the work, yet have no idea what would be a sensible high-level approach to the task at hand. I'm still pretty new to the ecosystem, so would really appreciate a bit of guidance from someone with more nix experience ;)
