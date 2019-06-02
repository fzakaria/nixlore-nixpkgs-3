From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 2019-05-03
Date: Sun, 02 Jun 2019 14:33:17 +0000
Message-ID: <58312.c498036562@nixpkgs.nixlore.dev>
In-Reply-To: <58312@nixpkgs.nixlore.dev>
References: <58312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58312#issuecomment-498036562
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, ofborg seems to have had no issues with it. I'm going to guess there's some hermeticity issues with keeping .git, but not keeping it breaks yuzu build. I think we're going to have to go with some custom patching for version detection :-(
