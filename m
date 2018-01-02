From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Tue, 02 Jan 2018 05:40:20 +0000
Message-ID: <33132.c354705925@nixpkgs.nixlore.dev>
In-Reply-To: <33132@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#issuecomment-354705925
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of being able to add plugins via nix conf but I don't really mind if it's not exposed. Now you need to do a bit of hunting as not all the plugins are available via plugin manager. @yegortimoshenko got a point about immutable plugins directory though - I'm currently running my hacked build from ~/Downloads/VCVRack so it is working as expected. Think it's quite reasonable to suggest this to upstream if not already there.
