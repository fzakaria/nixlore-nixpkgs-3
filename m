From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pinentry_mac: use xcbuild
Date: Thu, 13 Apr 2017 01:13:02 +0000
Message-ID: <24838.c293749610@nixpkgs.nixlore.dev>
In-Reply-To: <24838@nixpkgs.nixlore.dev>
References: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838#issuecomment-293749610
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me if no one has anything to fix.

Some notes on xib2nib:

- it only supports "CocoaTouch" layouts and storyboards not "Cocoa"
- we can get it working eventually, but there isn't much documentation on Cocoa layouts
- the IBCocoa .nib format seems to be a nskeyedarchive but I don't know how to extract it without a defined struct
