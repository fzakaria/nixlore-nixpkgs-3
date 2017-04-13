From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pinentry_mac: use xcbuild
Date: Thu, 13 Apr 2017 01:54:20 +0000
Message-ID: <24838.c293755129@nixpkgs.nixlore.dev>
In-Reply-To: <24838@nixpkgs.nixlore.dev>
References: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838#issuecomment-293755129
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably because iOS is more locked down and stuff so you can't use some other layout tools like in gtk or qt. Also Cocoa has a lot more features that need to be included to work while CocoaTouch has relatively less. Even for CocoaTouch I don't think it works with 100% of layouts.
