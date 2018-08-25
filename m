From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Sat, 25 Aug 2018 18:40:42 +0000
Message-ID: <45345.c415988645@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-415988645
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the contribution!

First, a friendly note, you did nothing wrong in asking! Though it's not unusual to have a PR aging, like a fine wine, for a couple of days once it is opened. More than a few days without activity *then* can become a worry. Some of the contributors (all?) work in spurts. I personally had this PR in my sights since the moment I saw it (which is why I labelled it); fixing a long-term regression is great!

* * *

Now, to the actual review! I'll be leaving other comments along the way, but I have a first task, an easy one, that needs your collaboration: The whole `nixpkgs` project is [expected to be indented using spaces](https://github.com/NixOS/nixpkgs/blob/master/.editorconfig), two-per-indent-level for `.nix` files. `nixos/tests/installer-child.nix` has mixed indents, with a section using tabs.

Expect more comments as now I'm actually reviewing the thing :smile:.
