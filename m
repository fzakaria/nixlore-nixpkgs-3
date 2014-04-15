From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add node-webkit, app runtime based on Chromium and node.js
Date: Tue, 15 Apr 2014 05:27:41 +0000
Message-ID: <1507.c40447030@nixpkgs.nixlore.dev>
In-Reply-To: <1507@nixpkgs.nixlore.dev>
References: <1507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1507#issuecomment-40447030
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this is far less trivial than I thought it would be and I tried to replicate the way they're patching vanilla Chromium in a reproducible way and didn't get it to work accross multiple channels. So at the moment I guess we don't have a big alternative to just base it on their fork of Chromium.

I'm now focussing on the rest of the issues of the chromium-refactor branch, so I think this will have to wait until after 14.04. :unamused:
