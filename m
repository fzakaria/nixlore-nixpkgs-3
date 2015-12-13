From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sun, 13 Dec 2015 14:48:16 +0000
Message-ID: <9250.c164266247@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-164266247
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra How should we move NixUP forward? I guess you would have to review the integration into NixOS, or? :) Is there anything I can do to help reviewing the code?
Maybe for now you would only need to review the changes that are made within the nixpkgs/nixos directory. There is some code that I copied from nixpkgs/nixos into nixpkgs/nixup to minimize the initial changes in nixpkgs/nixos. I would try to remove the duplicated code once NixUP is merged, so you wouldn't have to review all the parts under nixpkgs/nixup in too much detail. But of course I'm happy to get as much feedback as possible :)
